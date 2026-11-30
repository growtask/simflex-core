<?php

namespace Simflex\Core\Auth\Auth;

use Simflex\Core\Auth\CookieTokenBag;
use Simflex\Core\Auth\Login;
use Simflex\Core\Auth\Models\UserAuth;
use Simflex\Core\Auth\SessionStorage;
use Simflex\Core\System\Session;

/**
 * Вход по cookie «Запомнить меня»: токен действует, учётная запись активна — сессия начинается с новым
 * идентификатором и пользователем (следующие запросы входят по ней), срок cookie и записи user_auth продлевается
 * на Login::REMEMBER_INTERVAL от этого входа
 */
class CookieMiddleware extends BaseMiddleware
{
    /**
     * @inheritDoc
     */
    public function handle(mixed $payload, \Closure $next): mixed
    {
        if ($payload) {
            return $next($payload);
        }
        $cookies = new CookieTokenBag(CookieTokenBag::defaultPrefix());
        $token = $cookies->get();
        if ($token) {
            $modelAuth = UserAuth::findByToken($token);
            if ($modelAuth && ($user = $this->findActiveUser((int)$modelAuth['user_id']))) {
                Session::regenerateId();
                SessionStorage::set($user->getId());
                $modelAuth->prolong(Login::REMEMBER_INTERVAL);
                $cookies->set($token, new \DateTime('+' . Login::REMEMBER_INTERVAL));
                return $next($user);
            }
        }
        return $next($payload);
    }
}
