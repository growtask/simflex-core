<?php

namespace Simflex\Core\Auth\SignOut;

use Simflex\Core\Auth\SessionStorage;
use Simflex\Core\System\Middleware\Handler;
use Simflex\Core\System\Session;

/**
 * Выход: сессия продолжается с новым идентификатором и без пользователя — старый идентификатор больше ничего не даёт
 */
class SessionMiddleware implements Handler
{
    /**
     * @inheritDoc
     */
    public function handle(mixed $payload, \Closure $next): mixed
    {
        Session::regenerateId();
        SessionStorage::set(null);
        return $next($payload);
    }
}
