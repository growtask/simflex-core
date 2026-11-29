<?php

namespace Simflex\Core\Auth\Auth;

use Simflex\Core\Auth\CookieTokenBag;
use Simflex\Core\Auth\Models\UserAuth;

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
                $cookies->prolong();
                return $next($user);
            }
        }
        return $next($payload);
    }
}
