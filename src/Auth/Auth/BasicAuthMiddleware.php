<?php

namespace Simflex\Core\Auth\Auth;

use Simflex\Core\Auth\Password;
use Simflex\Core\System\Container;

class BasicAuthMiddleware extends BaseMiddleware
{
    /**
     * @inheritDoc
     */
    public function handle(mixed $payload, \Closure $next): mixed
    {
        if ($payload) {
            return $next($payload);
        }
        $request = Container::getRequest();
        $login = $request?->server('PHP_AUTH_USER');
        $password = $request?->server('PHP_AUTH_PW');
        if (is_string($login) && $login !== '' && is_string($password) && $password !== '') {
            $userClass = Container::getFactory()->getStatic($this->userModelClass);
            $user = $userClass::findOne(['login' => $login]);
            if ($user && Password::verify($password, (string)$user->password)) {
                Password::upgradeLegacy($user, $password);
                return $next($user);
            }
        }
        return $next($payload);
    }
}
