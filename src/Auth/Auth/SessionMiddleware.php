<?php

namespace Simflex\Core\Auth\Auth;

use Simflex\Core\Auth\SessionStorage;

class SessionMiddleware extends BaseMiddleware
{
    /**
     * @inheritDoc
     */
    public function handle(mixed $payload, \Closure $next): mixed
    {
        if ($payload) {
            return $next($payload);
        }
        $userId = SessionStorage::get();
        if ($userId && ($user = $this->findActiveUser((int)$userId))) {
            return $next($user);
        }
        return $next($payload);
    }
}
