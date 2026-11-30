<?php

namespace Simflex\Core\Auth;

use Simflex\Core\Auth\Models\LoginAttempt;
use Simflex\Core\DB\Expr;
use Simflex\Core\DB\Where;
use Simflex\Core\System\Container;

/**
 * Защита входа от перебора паролей; пределы — в конфиге (ConfigBase::$loginMaxFailures и др.).
 *
 * По логину: после $maxFailures неудачных попыток подряд (без успешного входа между ними) за $lockMinutes вход по
 * этому логину закрыт до времени последней неудачи + $lockMinutes. По IP (перебор разных логинов с одного адреса):
 * $ipMaxFailures неудач с одного IP за $lockMinutes — вход с этого IP закрыт так же, по любым логинам. IP —
 * Request::getIp(). За $warnRemaining попыток до блокировки форма входа может предупредить об остатке.
 *
 * Журнал login_attempt (Models\LoginAttempt): попытка до блокировки — своя строка. Во время блокировки строка одна
 * на блокировку (locked = 1, первая попытка), остальные только увеличивают её repeats и time_update — бот, который
 * долбит форму, не раздувает таблицу; блокировку такие попытки не продлевают. Неудача по логину неактивной учётной
 * записи помечается inactive = 1 и связывается с ней через user_id. При записи новой строки удаляются записи старше
 * $keepDays и всё сверх $maxRows последних — cron не нужен.
 */
class LoginThrottle
{
    /** Длина колонки login_attempt.ip: IPv6 в самой длинной записи */
    protected const IP_LENGTH = 45;
    /** Длина колонок login_attempt.login и user_agent */
    protected const TEXT_LENGTH = 255;

    public readonly int $maxFailures;
    public readonly int $ipMaxFailures;
    public readonly int $lockMinutes;
    public readonly int $warnRemaining;
    public readonly int $keepDays;
    public readonly int $maxRows;

    /**
     * Пределы по умолчанию — из конфига сайта; параметр задаёт свой предел (тесты, отдельная форма входа)
     */
    public function __construct(
        ?int $maxFailures = null,
        ?int $ipMaxFailures = null,
        ?int $lockMinutes = null,
        ?int $warnRemaining = null,
        ?int $keepDays = null,
        ?int $maxRows = null,
    ) {
        $config = Container::getConfig();
        $this->maxFailures = $maxFailures ?? $config->loginMaxFailures;
        $this->ipMaxFailures = $ipMaxFailures ?? $config->loginIpMaxFailures;
        $this->lockMinutes = $lockMinutes ?? $config->loginLockMinutes;
        $this->warnRemaining = $warnRemaining ?? $config->loginWarnRemaining;
        $this->keepDays = $keepDays ?? $config->loginAttemptKeepDays;
        $this->maxRows = $maxRows ?? $config->loginAttemptMaxRows;
    }

    /**
     * Логин в журнале и при поиске пользователя: без пробелов по краям, в нижнем регистре, не длиннее колонки
     */
    public static function normalize(string $login): string
    {
        return mb_substr(mb_strtolower(trim($login)), 0, self::TEXT_LENGTH);
    }

    /**
     * Состояние входа по логину сейчас
     *
     * @return array{failures: int, remaining: int, lockedUntil: ?int} failures — неудач подряд за $lockMinutes,
     *     remaining — сколько попыток осталось до блокировки, lockedUntil — метка времени конца блокировки
     */
    public function getStatus(string $login, ?int $now = null): array
    {
        $now ??= time();
        $login = self::normalize($login);
        $since = $this->formatTime($now - $this->lockMinutes * 60);
        $lastSuccess = LoginAttempt::findAdv()->select('MAX(time_create)')
            ->where(['login' => $login, 'success' => 1])->fetchScalar();
        $from = $lastSuccess !== null && (string)$lastSuccess > $since ? (string)$lastSuccess : $since;
        $row = LoginAttempt::findAdv()->asArray()->select(['COUNT(*) failures', 'MAX(time_create) last_time'])
            ->where(['login' => $login, 'success' => 0, 'locked' => 0])
            ->andWhere('time_create > :since')->bind(['since' => $from])
            ->fetchOne();
        $failures = (int)($row['failures'] ?? 0);
        $lockedUntil = null;
        if ($failures >= $this->maxFailures && !empty($row['last_time'])) {
            $lockedUntil = $this->getLockEnd((string)$row['last_time'], $now);
        }

        return [
            'failures' => $failures,
            'remaining' => max(0, $this->maxFailures - $failures),
            'lockedUntil' => $lockedUntil,
        ];
    }

    /**
     * Вход с IP закрыт: $ipMaxFailures неудач с него за $lockMinutes по любым логинам — до последней неудачи +
     * $lockMinutes (попытки во время блокировки её не продлевают). Метка времени конца или null; пустой IP
     * (адрес не определён) не блокируется
     */
    public function getIpLockedUntil(string $ip, ?int $now = null): ?int
    {
        if ($ip === '') {
            return null;
        }
        $now ??= time();
        $row = LoginAttempt::findAdv()->asArray()->select(['COUNT(*) failures', 'MAX(time_create) last_time'])
            ->where(['ip' => mb_substr($ip, 0, self::IP_LENGTH), 'success' => 0, 'locked' => 0])
            ->andWhere('time_create > :since')->bind(['since' => $this->formatTime($now - $this->lockMinutes * 60)])
            ->fetchOne();
        if ((int)($row['failures'] ?? 0) < $this->ipMaxFailures || empty($row['last_time'])) {
            return null;
        }

        return $this->getLockEnd((string)$row['last_time'], $now);
    }

    /**
     * Вход закрыт по логину или по IP — метка времени конца (позднейшая из двух) или null
     */
    public function getLockedUntil(string $login, string $ip, ?int $now = null): ?int
    {
        $byLogin = $this->getStatus($login, $now)['lockedUntil'];
        $byIp = $this->getIpLockedUntil($ip, $now);

        return $byLogin === null && $byIp === null ? null : max((int)$byLogin, (int)$byIp);
    }

    /**
     * Остаток попыток, о котором стоит предупредить: не больше $warnRemaining, иначе null
     */
    public function getWarnRemaining(string $login, ?int $now = null): ?int
    {
        $remaining = $this->getStatus($login, $now)['remaining'];

        return $remaining <= $this->warnRemaining ? $remaining : null;
    }

    /**
     * Записать попытку. Попытка во время блокировки ($isLocked) добавляется к строке этой блокировки, если она уже
     * есть; новая строка удаляет записи старше $keepDays и сверх $maxRows
     *
     * @param int|null $userId Пользователь: вошедший или неактивная учётная запись с этим логином
     * @param bool $isInactive Логин неактивной учётной записи
     */
    public function record(
        string $login,
        string $ip,
        string $userAgent,
        bool $isSuccess,
        ?int $userId = null,
        bool $isLocked = false,
        bool $isInactive = false,
        ?int $now = null,
    ): void {
        $now ??= time();
        $login = self::normalize($login);
        if ($isLocked && $this->repeatLock($login, $now)) {
            return;
        }
        $attempt = LoginAttempt::insert([
            'time_create' => $this->formatTime($now),
            'login' => $login,
            'ip' => mb_substr($ip, 0, self::IP_LENGTH),
            'user_agent' => mb_substr($userAgent, 0, self::TEXT_LENGTH),
            'user_id' => $userId,
            'success' => $isSuccess ? 1 : 0,
            'locked' => $isLocked ? 1 : 0,
            'inactive' => $isInactive ? 1 : 0,
        ]);
        $this->prune((int)$attempt?->getId(), $now);
    }

    /**
     * Удалить записи старше $keepDays и сверх $maxRows последних. Сверх лимита — самые старые по первичному ключу:
     * удаление по диапазону ключа, без перебора таблицы
     */
    protected function prune(int $lastId, int $now): void
    {
        LoginAttempt::bulkDelete(
            (new Where('time_create < :before'))->bind(['before' => $this->formatTime($now - $this->keepDays * 86400)])
        );
        $overId = $lastId - $this->maxRows;
        if ($overId > 0) {
            LoginAttempt::bulkDelete((new Where('attempt_id <= :over_id'))->bind(['over_id' => $overId]));
        }
    }

    /**
     * Ещё одна попытка во время блокировки: если последняя строка логина за $lockMinutes — строка этой блокировки,
     * увеличить её счётчик. Блокировка длится $lockMinutes от последней неудачи, а её первая строка пишется после
     * этой неудачи — значит, все попытки одной блокировки укладываются в $lockMinutes от первой
     */
    protected function repeatLock(string $login, int $now): bool
    {
        $last = LoginAttempt::findAdv()->asArray()->select(['attempt_id', 'locked'])->where(['login' => $login])
            ->andWhere('time_create > :since')->bind(['since' => $this->formatTime($now - $this->lockMinutes * 60)])
            ->orderBy('attempt_id DESC')->limit(1)->fetchOne();
        if (!$last || !(int)$last['locked']) {
            return false;
        }

        return LoginAttempt::bulkUpdate(
            ['repeats' => new Expr('repeats + 1'), 'time_update' => $this->formatTime($now)],
            ['attempt_id' => (int)$last['attempt_id']]
        );
    }

    /** Конец блокировки по времени последней неудачи; null — уже закончилась */
    protected function getLockEnd(string $lastTime, int $now): ?int
    {
        $until = (int)strtotime($lastTime) + $this->lockMinutes * 60;

        return $until > $now ? $until : null;
    }

    protected function formatTime(int $timestamp): string
    {
        return date('Y-m-d H:i:s', $timestamp);
    }
}
