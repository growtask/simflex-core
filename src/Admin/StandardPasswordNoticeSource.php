<?php

namespace Simflex\Core\Admin;

use Simflex\Core\Auth\Password;
use Simflex\Core\Models\User;
use Simflex\Core\System\Container;
use Simflex\Core\System\Privilege;
use Simflex\Core\System\Session;

final class StandardPasswordNoticeSource implements NoticeSource
{
    public const SESSION_KEY = 'simflex.admin.standard_passwords';
    private const array STANDARD_PASSWORDS = ['12345'];

    public function getNotices(): array
    {
        if (Container::getConfig()->devMode || !Container::getUser()?->ican(Privilege::ADMIN)) {
            return [];
        }

        $hashes = User::findAdv()->select('password')->modify('hasPrivileges', [Privilege::ADMIN])
            ->andWhere("password <> ''")->modify('activeAccount')
            ->orderBy('user_id')->fetchColumn();
        $fingerprint = hash('sha256', implode("\0", $hashes));
        $cached = Session::get(self::SESSION_KEY);
        if (!is_array($cached) || ($cached['fingerprint'] ?? null) !== $fingerprint) {
            $cached = ['fingerprint' => $fingerprint, 'hasStandardPassword' => $this->hasStandardPassword($hashes)];
            Session::set(self::SESSION_KEY, $cached);
        }

        return $cached['hasStandardPassword'] ? [
            new Notice(
                'standard_passwords',
                NoticeLevel::Warning,
                'Поменяйте стандартные пароли',
                'У одной или нескольких учётных записей с доступом в админку используется стандартный пароль.',
            ),
        ] : [];
    }

    private function hasStandardPassword(array $hashes): bool
    {
        foreach (array_unique($hashes) as $hash) {
            foreach (self::STANDARD_PASSWORDS as $password) {
                if (Password::verify($password, (string)$hash)) {
                    return true;
                }
            }
        }

        return false;
    }
}
