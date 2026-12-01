<?php

namespace Simflex\Core\Auth\Models;

use Simflex\Core\System\Container;
use Simflex\Core\DB\Expr;
use Simflex\Core\System\ModelBase;

/**
 * Класс UserAuth
 * @package Simflex\Core\Auth\Models
 * @property string $token Открытый токен на экземпляре, только что возвращённом create().
 */
class UserAuth extends ModelBase
{
    protected static string $table = 'user_auth';
    protected static string $primaryKeyName = 'auth_id';
    private ?string $issuedToken = null;

    public static function create(int|string|null $userId, string $validInterval = '1 WEEK'): ?static
    {
        $token = bin2hex(random_bytes(32));
        $useragent = Container::getRequest()?->getUserAgent() ?? '';
        $model = new static();
        $success = $model->save([
            'user_id' => $userId,
            'token' => hash('sha256', $token),
            'time_expires' => new Expr("NOW() + INTERVAL $validInterval"),
            'useragent' => $useragent,
            'ip' => static::getRemoteAddr(),
        ]);
        if (!$success) {
            return null;
        }

        $model->issuedToken = $token;
        return $model;
    }

    public function offsetGet(mixed $offset): mixed
    {
        if ($offset === 'token' && $this->issuedToken !== null) {
            return $this->issuedToken;
        }

        return parent::offsetGet($offset);
    }

    protected static function getRemoteAddr(): string
    {
        return Container::getRequest()?->getIp() ?? '';
    }

    public static function findByToken(string $token): ?static
    {
        static::bulkDelete(['time_last_login < NOW() - INTERVAL 1 YEAR']);
        return static::findOne(['time_expires > NOW()', 'token' => hash('sha256', $token)]);
    }

    /**
     * Отозвать токен «Запомнить меня»: при выходе и новом входе в этом браузере украденная cookie перестаёт
     * действовать сразу, а не по истечении срока
     */
    public static function deleteByToken(string $token): bool
    {
        if ($token === '') {
            return true;
        }

        return static::bulkDelete(['token' => hash('sha256', $token)]);
    }

    /**
     * Продлить токен на $validInterval от этого входа: вход по cookie. bulkUpdate(), а не update(): update()
     * передаёт значения параметрами и не принимает выражения Expr
     */
    public function prolong(string $validInterval = '1 WEEK'): bool
    {
        return static::bulkUpdate([
            'time_expires' => new Expr("NOW() + INTERVAL $validInterval"),
            'time_last_login' => new Expr('NOW()'),
            'ip' => static::getRemoteAddr(),
        ], [static::getPrimaryKeyName() => $this->getId()]);
    }
}
