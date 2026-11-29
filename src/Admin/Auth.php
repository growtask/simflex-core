<?php

namespace Simflex\Core\Admin;

use Simflex\Core\System\Container;
use Simflex\Core\Admin\Plugins\Log\Log;
use Simflex\Core\Auth\Bootstrap;
use Simflex\Core\Auth\CookieTokenBag;
use Simflex\Core\Auth\Models\UserAuth;
use Simflex\Core\Auth\Password;
use Simflex\Core\Auth\SessionStorage;
use Simflex\Core\Models\User;
use Simflex\Core\Extensions\Alert\Alert;
use Simflex\Core\System\Privilege;

class Auth
{
    public const REMEMBER_ME_INTERVAL = '1 WEEK';

    /** Сообщение о неудачном входе: одно и то же для неверного логина, пароля и пользователя без доступа */
    public const WRONG_LOGIN_MESSAGE = 'Неверный логин или пароль';

    public static function login($login, $password, bool $isRemember, string $redirect): void
    {
        if ($login === null && $password === null) {
            return;
        }
        if (empty($login) || empty($password)) {
            Alert::error('Введите логин и пароль');
            return;
        }

        $successLogin = false;
        $redirect = self::getSafeRedirect($redirect);
        if (is_string($login) && is_string($password) && preg_match('@^[0-9a-z_\@\-\.]+$@i', $login)) {
            // активный пользователь активной роли
            $row = User::findAdv()
                ->asArray()
                ->select('user.*')
                ->where(['user.login' => strtolower($login)])
                ->modify('activeAccount')
                ->fetchOne();
            if ($row && Password::verify($password, (string)$row['password'])) {
                $user = (new User())->fill($row);
                if ($user->ican(Privilege::ADMIN)) {
                    Password::upgradeLegacy($user, $password);
                    SessionStorage::set($row['user_id']);
                    Bootstrap::authByUser($user);
                    if ($isRemember) {
                        $auth = UserAuth::create($row['user_id'], static::REMEMBER_ME_INTERVAL);
                        if ($auth) {
                            $cookies = new CookieTokenBag(CookieTokenBag::defaultPrefix());
                            $cookies->set($auth->token, new \DateTime(static::REMEMBER_ME_INTERVAL));
                        }
                    }
                    $successLogin = true;
                    $logLogin = $login;
                    Log::a('login_success', "Логин: $logLogin");
                }
            }
        }
        if (!$successLogin) {
            Log::a('login_attempt', 'Логин: ' . (is_string($login) ? $login : ''));
            Alert::error(static::WRONG_LOGIN_MESSAGE);
        }

        header("Location: $redirect");
        exit;
    }

    private static function getSafeRedirect(string $redirect): string
    {
        if (!str_starts_with($redirect, '/') || str_starts_with($redirect, '//')
            || str_starts_with($redirect, '/\\') || preg_match('~[\x00-\x1f\x7f]~', $redirect)
        ) {
            return '/';
        }

        return $redirect;
    }

    public static function logout(): never
    {
        $redirect = Container::getRequest()->request('r', Page::url());
        Bootstrap::signOut();
        header('Location: ' . self::getSafeRedirect(is_string($redirect) ? $redirect : ''));
        exit;
    }
}
