<?php

namespace Simflex\Core\Auth\SignOut;

use Simflex\Core\Auth\CookieTokenBag;
use Simflex\Core\Auth\Models\UserAuth;
use Simflex\Core\System\Middleware\Handler;

/**
 * Выход: токен «Запомнить меня» этого браузера отзывается в user_auth (украденная копия cookie больше не входит),
 * cookie удаляется
 */
class CookieMiddleware implements Handler
{
    /**
     * @inheritDoc
     */
    public function handle(mixed $payload, \Closure $next): mixed
    {
        $cookies = new CookieTokenBag(CookieTokenBag::defaultPrefix());
        UserAuth::deleteByToken((string)$cookies->get());
        $cookies->delete();
        return $next($payload);
    }
}
