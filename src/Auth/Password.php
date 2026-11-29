<?php

namespace Simflex\Core\Auth;

use Simflex\Core\Models\User;

final class Password
{
    public static function hash(#[\SensitiveParameter] string $password): string
    {
        return password_hash($password, PASSWORD_DEFAULT);
    }

    public static function verify(#[\SensitiveParameter] string $password, string $hash): bool
    {
        return self::isLegacyHash($hash)
            ? hash_equals($hash, md5($password))
            : password_verify($password, $hash);
    }

    /** Вызывается после успешной проверки пароля. Одновременная смена пароля сохраняет приоритет. */
    public static function upgradeLegacy(User $user, #[\SensitiveParameter] string $password): void
    {
        $hash = (string)$user->password;
        if (self::isLegacyHash($hash) || password_needs_rehash($hash, PASSWORD_DEFAULT)) {
            $user::bulkUpdate(['password' => self::hash($password)], [
                'user_id' => $user->getId(),
                'password' => $hash,
            ]);
        }
    }

    private static function isLegacyHash(string $hash): bool
    {
        return preg_match('/^[a-f0-9]{32}$/D', $hash) === 1;
    }
}
