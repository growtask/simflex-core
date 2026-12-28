<?php

namespace Simflex\Core\Admin;

use Simflex\Core\System\Container;
use Simflex\Core\Admin\Plugins\Log\Log;
use Simflex\Core\Auth\Bootstrap;
use Simflex\Core\Auth\Login;
use Simflex\Core\Auth\LoginStatus;
use Simflex\Core\Mail\EmailText;
use Simflex\Core\System\Privilege;
use Simflex\Core\System\Session;

/**
 * Вход в админку и выход: форма входа (theme/tpl/login.tpl) отправляет логин и пароль, вход выполняет общий сервис
 * Auth\Login с привилегией Privilege::ADMIN, здесь — сообщения и переход по адресу возврата
 */
class Auth
{
    /** Срок «Запомнить меня» в админке в формате MySQL INTERVAL */
    public const REMEMBER_ME_INTERVAL = Login::REMEMBER_INTERVAL;

    /** Ключ сессии с тем, что показать в форме входа после неудачной попытки */
    public const FORM_STATE_SESSION_KEY = 'sf_admin_login_form';

    /** Сообщение о неудачном входе: одно и то же для неверного логина, пароля и пользователя без доступа */
    public const WRONG_LOGIN_MESSAGE = 'Неверный логин или пароль';

    /** Подсказка о скорой блокировке; первое %s — сколько попыток осталось, второе — на сколько закроется вход */
    public const REMAINING_MESSAGE = '%s. Потом вход заблокируется на %s.';

    /** Заголовок предупреждения перед последней попыткой и пояснение к нему (%s — срок блокировки) */
    public const LAST_ATTEMPT_TITLE = 'Осталась последняя попытка';
    public const LAST_ATTEMPT_MESSAGE = 'Если и она будет неудачной, вход заблокируется на %s.';

    /** Закрытый вход (защита от перебора): заголовок (%s — срок) и пояснение (%s — когда откроется) */
    public const LOCKED_TITLE = 'Вход заблокирован на %s';
    public const LOCKED_MESSAGE = 'Слишком много неудачных попыток подряд. Вход откроется %s. '
        . 'Если доступ нужен раньше, нажмите «Не помню пароль».';

    /** Форма отправлена с устаревшим токеном: сессия закончилась, пока страница была открыта */
    public const EXPIRED_TITLE = 'Страница устарела';
    public const EXPIRED_MESSAGE = 'Мы обновили форму — введите логин и пароль ещё раз.';

    /** Подписи под пустыми полями */
    public const EMPTY_LOGIN_MESSAGE = 'Введите логин';
    public const EMPTY_PASSWORD_MESSAGE = 'Введите пароль';

    public static function login($login, $password, bool $isRemember, string $redirect): void
    {
        if ($login === null && $password === null) {
            return;
        }

        $redirect = Login::getSafeRedirect($redirect);
        $login = is_string($login) ? trim($login) : '';
        $password = is_string($password) ? $password : '';

        if ($login === '' || $password === '') {
            static::saveFormState(['login' => $login, 'errors' => array_filter([
                'login' => $login === '' ? static::EMPTY_LOGIN_MESSAGE : '',
                'password' => $password === '' ? static::EMPTY_PASSWORD_MESSAGE : '',
            ])]);
            Container::getResponse()->redirectNow($redirect);
        }

        $result = (new Login(Container::getRequest(), rememberInterval: static::REMEMBER_ME_INTERVAL))
            ->attempt($login, $password, $isRemember, Privilege::ADMIN);
        if ($result->isSuccess()) {
            Log::a('login_success', 'Логин: ' . $login);
        } else {
            Log::a('login_attempt', 'Логин: ' . $login);
            static::saveFormState(
                ['login' => $login]
                + static::getFailureNotice($result->status, $result->remaining, $result->lockedUntil)
            );
        }

        Container::getResponse()->redirectNow($redirect);
    }

    /**
     * Форма входа отправлена с неверным CSRF-токеном: вместо JSON-ошибки — та же форма с пояснением
     */
    public static function rejectExpiredForm(mixed $redirect): never
    {
        static::saveFormState([
            'style' => 'alert',
            'title' => static::EXPIRED_TITLE,
            'text' => static::EXPIRED_MESSAGE,
        ]);
        Container::getResponse()->redirectNow(Login::getSafeRedirect($redirect, default: Page::url()));
    }

    public static function logout(): never
    {
        $redirect = Container::getRequest()->request('r', Page::url());
        Bootstrap::signOut();
        Container::getResponse()->redirectNow(Login::getSafeRedirect($redirect));
    }

    /**
     * Что показать в форме входа (login.tpl); читается один раз
     *
     * @return array{login: string, style: string, title: string, text: string, isLocked: bool,
     *     errors: array{login?: string, password?: string}}
     */
    public static function takeFormState(): array
    {
        $state = Session::get(static::FORM_STATE_SESSION_KEY);
        if ($state !== null) {
            Session::set(static::FORM_STATE_SESSION_KEY, null);
        }

        return (is_array($state) ? $state : [])
            + ['login' => '', 'style' => '', 'title' => '', 'text' => '', 'isLocked' => false, 'errors' => []];
    }

    protected static function saveFormState(array $state): void
    {
        Session::set(static::FORM_STATE_SESSION_KEY, $state);
    }

    /**
     * Уведомление о неудачном входе: неверный логин или пароль (с остатком попыток, когда пора предупредить),
     * последняя попытка или закрытый вход со временем, до которого он закрыт
     *
     * @return array{style: string, title: string, text: string, isLocked: bool}
     */
    protected static function getFailureNotice(LoginStatus $status, ?int $remaining, ?int $lockedUntil): array
    {
        $duration = static::formatDuration(Container::getConfig()->loginLockMinutes);
        $notice = ['style' => 'error', 'title' => static::WRONG_LOGIN_MESSAGE, 'text' => '', 'isLocked' => false];

        if ($status === LoginStatus::Locked) {
            $until = date('d.m.Y', (int)$lockedUntil) . ' в ' . date('H:i', (int)$lockedUntil);

            return [
                'title' => sprintf(static::LOCKED_TITLE, $duration),
                'text' => sprintf(static::LOCKED_MESSAGE, $until),
                'isLocked' => true,
            ] + $notice;
        }
        if ($remaining === 1) {
            return [
                'style' => 'alert',
                'title' => static::LAST_ATTEMPT_TITLE,
                'text' => sprintf(static::LAST_ATTEMPT_MESSAGE, $duration),
            ] + $notice;
        }
        if ($remaining !== null && $remaining > 1) {
            $left = EmailText::plural($remaining, 'попытка', 'попытки', 'попыток');
            $verb = $remaining % 10 === 1 && $remaining % 100 !== 11 ? 'Осталась ' : 'Осталось ';
            $notice['text'] = sprintf(static::REMAINING_MESSAGE, $verb . $left, $duration);
        }

        return $notice;
    }

    /** Срок блокировки словами: «15 минут», «1 час», «24 часа» */
    protected static function formatDuration(int $minutes): string
    {
        return $minutes >= 60 && $minutes % 60 === 0
            ? EmailText::plural(intdiv($minutes, 60), 'час', 'часа', 'часов')
            : EmailText::plural($minutes, 'минуту', 'минуты', 'минут');
    }
}
