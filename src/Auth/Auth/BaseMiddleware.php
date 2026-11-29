<?php

namespace Simflex\Core\Auth\Auth;

use Simflex\Core\System\Middleware\Handler;
use Simflex\Core\Models\User;
use Simflex\Core\System\Container;

/**
 * Класс модели пользователя — User, переопределяется через
 * Container::getFactory()->override(User::class, AppUser::class)
 */
abstract class BaseMiddleware implements Handler
{
    /**
     * @var class-string<User>
     */
    protected string $userModelClass = User::class;

    protected function findActiveUser(int|array $condition): ?User
    {
        /** @var class-string<User> $userClass */
        $userClass = Container::getFactory()->getStatic($this->userModelClass);
        if (is_int($condition)) {
            $condition = [$userClass::getPrimaryKeyName() => $condition];
        }
        return $userClass::findAdv()->where($condition)->modify('activeAccount')->limit(1)->fetchOne();
    }
}
