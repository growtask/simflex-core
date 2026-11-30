<?php

namespace Simflex\Core\Admin\Plugins\Log;

use Simflex\Core\System\Container;
use Simflex\Core\Models\Log as LogModel;

/**
 * Журнал админки (таблица log, раздел «Журнал»): вход в админку — login_success, неудачная попытка — login_attempt.
 * Защиту от перебора ведёт отдельный журнал попыток входа login_attempt (Auth\LoginThrottle)
 */
class Log
{
    public static function a(string $action, string $data): void
    {
        LogModel::insert([
            'action' => $action,
            'ip' => (string)Container::getRequest()?->getIp(),
            'browser' => (string)Container::getRequest()?->getUserAgent(),
            'data' => $data,
        ]);
    }
}
