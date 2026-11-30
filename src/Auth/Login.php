<?php

namespace Simflex\Core\Auth;

use Simflex\Core\Auth\Models\UserAuth;
use Simflex\Core\Http\Request;
use Simflex\Core\Models\User;
use Simflex\Core\System\Container;
use Simflex\Core\System\Session;

/**
 * Вход по логину и паролю — общий для админки и сайтов: проверка пароля (Password), защита от перебора
 * (LoginThrottle), новая сессия и токен «Запомнить меня». Ничего не выводит и не перенаправляет: что показать
 * посетителю, решает вызывающий код по LoginResult.
 *
 * ```php
 * $result = (new Login($request))->attempt($login, $password, $isRemember, Privilege::ADMIN);
 * if ($result->status === LoginStatus::Locked) { ... $result->lockedUntil ... }
 * ```
 *
 * Выход — Bootstrap::signOut(): он тоже начинает сессию заново и отзывает токен этого браузера.
 */
class Login
{
    /** Срок cookie «Запомнить меня» и записи user_auth; продлевается при каждом входе по cookie */
    public const REMEMBER_INTERVAL = '1 WEEK';

    /** Самый длинный адрес возврата, который принимает getSafeRedirect() */
    public const REDIRECT_MAX_LENGTH = 2048;

    protected LoginThrottle $throttle;

    /**
     * @param string $rememberInterval Срок «Запомнить меня» в формате MySQL INTERVAL: «1 WEEK», «30 DAY»
     */
    public function __construct(
        protected Request $request,
        ?LoginThrottle $throttle = null,
        protected string $rememberInterval = self::REMEMBER_INTERVAL,
    ) {
        if (!self::isInterval($rememberInterval)) {
            throw new \InvalidArgumentException("Login: bad remember interval $rememberInterval");
        }
        $this->throttle = $throttle ?? new LoginThrottle();
    }

    /**
     * Войти. Логин сравнивается без пробелов по краям и без учёта регистра; входит только активная учётная запись
     * с активной ролью и, если задана, привилегией $privilege. Каждая попытка пишется в журнал LoginThrottle.
     * При успехе: устаревший хеш пароля обновляется, токен «Запомнить меня» этого браузера отзывается,
     * сессия начинается с новым идентификатором, пользователь — в контейнере, при $isRemember — новый токен в cookie
     *
     * @param string|null $privilege Привилегия, без которой вход не засчитывается (админка — Privilege::ADMIN)
     */
    public function attempt(
        string $login,
        #[\SensitiveParameter] string $password,
        bool $isRemember,
        ?string $privilege = null,
    ): LoginResult {
        $login = LoginThrottle::normalize($login);
        $ip = $this->request->getIp();
        $userAgent = $this->request->getUserAgent();
        $lockedUntil = $this->throttle->getLockedUntil($login, $ip);
        if ($lockedUntil !== null) {
            $this->throttle->record($login, $ip, $userAgent, false, isLocked: true);
            return new LoginResult(LoginStatus::Locked, lockedUntil: $lockedUntil);
        }

        $user = $login !== '' ? $this->findActiveUser($login) : null;
        if ($user && Password::verify($password, (string)$user->password)
            && ($privilege === null || $user->ican($privilege))
        ) {
            Password::upgradeLegacy($user, $password);
            $this->signIn($user, $isRemember);
            $this->throttle->record($login, $ip, $userAgent, true, $user->getId());
            return new LoginResult(LoginStatus::Success, $user);
        }

        $inactiveId = !$user && $login !== '' ? $this->findInactiveUserId($login) : null;
        $this->throttle->record($login, $ip, $userAgent, false, $inactiveId, isInactive: $inactiveId !== null);
        $lockedUntil = $this->throttle->getLockedUntil($login, $ip);
        if ($lockedUntil !== null) {
            return new LoginResult(LoginStatus::Locked, lockedUntil: $lockedUntil);
        }

        return new LoginResult(LoginStatus::Wrong, remaining: $this->throttle->getWarnRemaining($login));
    }

    /**
     * Адрес возврата после входа или выхода: только путь от корня своего сайта, иначе $default. Отклоняются адрес
     * длиннее REDIRECT_MAX_LENGTH, адреса другого сайта («//host», «/\host») — в том числе закодированные
     * (%2F, %5C), управляющие символы (и закодированные), пробел без кодирования, а также пути из $forbiddenPaths:
     * путь равен префиксу или вложен в него («/auth» запрещает «/auth» и «/auth/login», но не «/authors»)
     *
     * @param string[] $forbiddenPaths Пути, на которые не возвращать: страница входа сайта и т. п.
     */
    public static function getSafeRedirect(mixed $target, array $forbiddenPaths = [], string $default = '/'): string
    {
        if (!is_string($target) || $target === '' || strlen($target) > self::REDIRECT_MAX_LENGTH) {
            return $default;
        }
        // в самом адресе пробелов нет; закодированный пробел (%20) в пути или запросе допустим
        $decoded = rawurldecode($target);
        foreach (['/[\\\\\x00-\x20\x7f]/' => $target, '/[\\\\\x00-\x1f\x7f]/' => $decoded] as $pattern => $address) {
            if (!str_starts_with($address, '/') || str_starts_with($address, '//') || preg_match($pattern, $address)) {
                return $default;
            }
        }
        $path = rtrim((string)strtok($decoded, '?#'), '/');
        foreach ($forbiddenPaths as $forbidden) {
            $forbidden = rtrim($forbidden, '/');
            if ($path === $forbidden || str_starts_with($path, $forbidden . '/')) {
                return $default;
            }
        }

        return $target;
    }

    /**
     * Начать сессию пользователя: новая сессия, токен «Запомнить меня» этого браузера заменяется новым или
     * удаляется
     */
    protected function signIn(User $user, bool $isRemember): void
    {
        $cookies = new CookieTokenBag(CookieTokenBag::defaultPrefix());
        UserAuth::deleteByToken((string)$cookies->get());
        Session::regenerateId();
        SessionStorage::set($user->getId());
        Bootstrap::authByUser($user);
        $auth = $isRemember ? UserAuth::create($user->getId(), $this->rememberInterval) : null;
        if ($auth) {
            $cookies->set($auth->token, new \DateTime('+' . $this->rememberInterval));
        } elseif ($cookies->get()) {
            $cookies->delete();
        }
    }

    protected function findActiveUser(string $login): ?User
    {
        $userClass = $this->getUserClass();
        $user = $userClass::findAdv()->where([$userClass::getTableName() . '.login' => $login])
            ->modify('activeAccount')->limit(1)->fetchOne();

        return $user instanceof User ? $user : null;
    }

    /**
     * Учётная запись с этим логином, которая не может войти: она сама или её роль неактивна
     */
    protected function findInactiveUserId(string $login): ?int
    {
        $userClass = $this->getUserClass();
        $id = $userClass::findAdv()->select($userClass::getPrimaryKeyName())
            ->where([$userClass::getTableName() . '.login' => $login])->fetchScalar();

        return $id !== null ? (int)$id : null;
    }

    /**
     * @return class-string<User> Модель пользователя: User или подкласс сайта (Container::getFactory()->override())
     */
    protected function getUserClass(): string
    {
        return Container::getFactory()->getStatic(User::class);
    }

    /** Интервал MySQL вида «1 WEEK»: он подставляется в запрос как есть */
    protected static function isInterval(string $interval): bool
    {
        return preg_match('/^\d+ (SECOND|MINUTE|HOUR|DAY|WEEK|MONTH|YEAR)$/iD', $interval) === 1;
    }
}
