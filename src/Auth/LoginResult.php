<?php

namespace Simflex\Core\Auth;

use Simflex\Core\Models\User;

/**
 * Итог попытки входа (Login::attempt()): статус и то, что нужно форме входа для сообщения
 */
final readonly class LoginResult
{
    /**
     * @param User|null $user Вошедший пользователь (Success)
     * @param int|null $remaining Сколько попыток осталось до блокировки (Wrong), если пора предупредить:
     *     не больше ConfigBase::$loginWarnRemaining; иначе null
     * @param int|null $lockedUntil Метка времени конца блокировки (Locked)
     */
    public function __construct(
        public LoginStatus $status,
        public ?User $user = null,
        public ?int $remaining = null,
        public ?int $lockedUntil = null,
    ) {
    }

    public function isSuccess(): bool
    {
        return $this->status === LoginStatus::Success;
    }
}
