<?php

namespace Simflex\Core\Auth\Models;

use Simflex\Core\System\ModelBase;

/**
 * Попытка входа (таблица login_attempt): журнал защиты от перебора (Auth\LoginThrottle). Попытка до блокировки —
 * своя строка; во время блокировки строка одна на блокировку (locked = 1): repeats — сколько ещё попыток было,
 * time_update — когда была последняя из них.
 *
 * @property int $attemptId
 * @property string $timeCreate
 * @property string|null $timeUpdate
 * @property string $login логин в нижнем регистре, без пробелов по краям (LoginThrottle::normalize())
 * @property string $ip
 * @property string $userAgent
 * @property int|null $userId пользователь: при успешном входе или неудаче по логину неактивной учётной записи
 * @property int $success
 * @property int $locked попытка во время блокировки: пароль не проверялся
 * @property int $repeats
 * @property int $inactive логин неактивной учётной записи (или её роли) на момент попытки
 */
class LoginAttempt extends ModelBase
{
    protected static string $table = 'login_attempt';
    protected static string $primaryKeyName = 'attempt_id';
}
