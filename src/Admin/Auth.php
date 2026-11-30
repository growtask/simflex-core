<?php

namespace Simflex\Core\Admin;

use Simflex\Core\System\Container;
use Simflex\Core\Admin\Plugins\Log\Log;
use Simflex\Core\Auth\Bootstrap;
use Simflex\Core\Auth\Login;
use Simflex\Core\Auth\LoginStatus;
use Simflex\Core\Extensions\Alert\Alert;
use Simflex\Core\System\Privilege;

/**
 * Вход в админку и выход: форма входа (theme/tpl/login.tpl) отправляет логин и пароль, вход выполняет общий сервис
 * Auth\Login с привилегией Privilege::ADMIN, здесь — сообщения и переход по адресу возврата
 */
class Auth
{
    /** Срок «Запомнить меня» в админке в формате MySQL INTERVAL */
    public const REMEMBER_ME_INTERVAL = Login::REMEMBER_INTERVAL;

    /** Сообщение о неудачном входе: одно и то же для неверного логина, пароля и пользователя без доступа */
    public const WRONG_LOGIN_MESSAGE = 'Неверный логин или пароль';

    /** Сообщение о закрытом входе (защита от перебора); %s — время, до которого вход закрыт */
    public const LOCKED_MESSAGE = 'Слишком много неудачных попыток входа. Попробуйте после %s';

    /** Предупреждение о скорой блокировке после неудачной попытки; %d — сколько попыток осталось */
    public const REMAINING_MESSAGE = 'До временной блокировки входа осталось попыток: %d';

    public static function login($login, $password, bool $isRemember, string $redirect): void
    {
        if ($login === null && $password === null) {
            return;
        }
        if (empty($login) || empty($password)) {
            Alert::error('Введите логин и пароль');
            return;
        }

        $redirect = Login::getSafeRedirect($redirect);
        $login = is_string($login) ? $login : '';
        $password = is_string($password) ? $password : '';
        $result = (new Login(Container::getRequest(), rememberInterval: static::REMEMBER_ME_INTERVAL))
            ->attempt($login, $password, $isRemember, Privilege::ADMIN);
        if ($result->isSuccess()) {
            Log::a('login_success', 'Логин: ' . $login);
        } else {
            Log::a('login_attempt', 'Логин: ' . $login);
            Alert::error(static::getFailureMessage($result->status, $result->remaining, $result->lockedUntil));
        }

        Container::getResponse()->redirectNow($redirect);
    }

    public static function logout(): never
    {
        $redirect = Container::getRequest()->request('r', Page::url());
        Bootstrap::signOut();
        Container::getResponse()->redirectNow(Login::getSafeRedirect($redirect));
    }

    /**
     * Сообщение о неудачном входе: неверный логин или пароль (с остатком попыток, когда пора предупредить) или
     * закрытый вход со временем, до которого он закрыт
     */
    protected static function getFailureMessage(LoginStatus $status, ?int $remaining, ?int $lockedUntil): string
    {
        if ($status === LoginStatus::Locked) {
            return sprintf(static::LOCKED_MESSAGE, date('H:i', (int)$lockedUntil));
        }
        if ($remaining === null || $remaining === 0) {
            return static::WRONG_LOGIN_MESSAGE;
        }

        return static::WRONG_LOGIN_MESSAGE . '. ' . sprintf(static::REMAINING_MESSAGE, $remaining);
    }
}
