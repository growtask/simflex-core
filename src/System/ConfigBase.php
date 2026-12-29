<?php

namespace Simflex\Core\System;

use Simflex\Core\DB\MySQL;

/**
 * Базовый класс конфигурации
 */
abstract class ConfigBase
{
    /**
     * @var array{
     *     adapter: string,
     *     host: string,
     *     user: string,
     *     password: string,
     *     name: string
     * }
     *     Параметры базы данных
     */
    public array $db = [
        'adapter' => MySQL::class,
        'host' => '127.0.0.1',
        'user' => 'simflex',
        'password' => 'simflex',
        'name' => 'simflex',
    ];

    /**
     * @var array{
     *     transport: string,
     *     host: string,
     *     port: string,
     *     security: string,
     *     username: string,
     *     password: string,
     * } Параметры почты. Значение поля "security" зависит от транспорта, проверьте, что именно ожидает
     * нужный транспорт. Для PHPMailer подходят эти:
     * https://phpmailer.github.io/PHPMailer/classes/PHPMailer-PHPMailer-PHPMailer.html#property_SMTPSecure
     *
     * В поле "transport" указывается класс. Он ОБЯЗАН реализовывать интерфейс Transport.
     */
    public array $mail = [
        'transport' => null,
        'host' => 'localhost',
        'port' => '25',
        'security' => '',
        'username' => '',
        'password' => '',
    ];

    /**
     * @var array{
     *     token: string
     * } Параметры Telegram
     */
    public array $telegram = [
        'token' => '',
    ];

    /**
     * @var string Компонент, загружаемый по умолчанию
     */
    public string $defaultComponent = '\Simflex\Core\Extensions\Content\Content';

    /**
     * @var string Класс, объявляющий привилегии пользователей: \Simflex\Core\System\Privilege или подкласс приложения
     */
    public string $privilegeClass = Privilege::class;

    /**
     * @var string Класс, объявляющий меню админки: \Simflex\Core\Admin\Menu или подкласс приложения
     */
    public string $adminMenuClass = \Simflex\Core\Admin\Menu::class;

    /**
     * @var string Класс, объявляющий модули макета админки: \Simflex\Core\Admin\AdminModules или подкласс приложения
     */
    public string $adminModulesClass = \Simflex\Core\Admin\AdminModules::class;

    /**
     * @var string Привилегия, без которой файловый менеджер админки недоступен (вдобавок к входу в админку,
     *      Privilege::ADMIN); сайт может сузить доступ, например до Privilege::DEV
     */
    public string $fileManagerPrivilege = Privilege::ADMIN;

    /**
     * @var string[] Таблицы, в которых файловый менеджер не ищет ссылки на файл перед удалением и переименованием
     *      (FileUsage): журналы и служебные. Сайт дополняет своими (журналы, кэши, очереди)
     */
    public array $fileUsageIgnoreTables = ['log', 'cron_log', 'migration', 'user_auth'];

    /**
     * @var string[] Системные папки каталога загрузок (от public/uf): файловый менеджер не даёт их удалить,
     *      переименовать и переместить. В них загружают файлы поля-таблицы и визуальный редактор
     */
    public array $fileManagerProtectedDirs = ['/images', '/files', '/video', '/audio'];

    /**
     * @var string[] Прокси перед сайтом: IP или подсети CIDR. Только от них Request::getIp() принимает адрес
     *      посетителя из X-Forwarded-For (последний в списке), от остальных — REMOTE_ADDR, а Request::isHttps() —
     *      протокол из X-Forwarded-Proto (последний в списке). По умолчанию — локальные и частные сети: прокси
     *      хостинга и Docker. Пустой список — X-Forwarded-For и X-Forwarded-Proto не читаются
     */
    public array $trustedProxies = [
        '127.0.0.0/8',
        '::1',
        '10.0.0.0/8',
        '172.16.0.0/12',
        '192.168.0.0/16',
        'fc00::/7',
    ];

    /**
     * @var int Защита входа от перебора (Auth\LoginThrottle): неудачных попыток подряд по одному логину, после
     *      которых вход по нему закрывается на $loginLockMinutes
     */
    public int $loginMaxFailures = 5;

    /**
     * @var int Неудачных попыток с одного IP по любым логинам за $loginLockMinutes, после которых вход с этого IP
     *      закрывается (перебор логинов)
     */
    public int $loginIpMaxFailures = 20;

    /**
     * @var int На сколько минут закрывается вход: от последней неудачной попытки
     */
    public int $loginLockMinutes = 15;

    /**
     * @var int За сколько попыток до блокировки форма входа предупреждает об остатке
     */
    public int $loginWarnRemaining = 2;

    /**
     * @var int Сколько дней хранится журнал попыток входа (login_attempt); старые записи удаляются при записи новых
     */
    public int $loginAttemptKeepDays = 60;

    /**
     * @var int Сколько последних записей журнала попыток входа хранится не больше
     */
    public int $loginAttemptMaxRows = 50000;

    /**
     * @var string Тема по умолчанию
     */
    public string $theme = 'default';

    /**
     * @var bool Включить инструменты разработчика
     */
    public bool $devMode = false;

    /**
     * @var bool Включить логирование независимо от инструментов разработчика
     */
    public bool $enableLogging = false;

    /**
     * @var string Префикс URL админки, например /admin. Ссылки меню админки задаются относительно него
     */
    public string $adminPath = '/admin';

    /**
     * @var array Лого админки (шапка, меню, вход): name — название (alt и aria-label), src и srcDark — путь
     *            к статике сайта для светлой и тёмной темы (asset() относительно public/assets/<тема>/).
     *            Пустой src — лого Simflex CMS ядра
     */
    public array $adminLogo = ['name' => 'Simflex CMS', 'src' => '', 'srcDark' => ''];

    /**
     * @var bool Писать лог еще и в файл в $logPath (по умолчанию лог идет только в stdout)
     */
    public bool $logToFile = false;

    /**
     * @var string Путь к логу, используется при включенном $logToFile; пусто - log/ в корне сайта
     */
    public string $logPath = '';

    /**
     * @var array<string, string> Файлы объявлений сайта (routes, events, services, commands), если они не в
     *      provider/<имя>.php; отсутствующий файл - пустой список
     */
    public array $files = [];

    /**
     * @var array Дополнительные пользовательские данные конфига
     */
    public array $extra = [];

    /**
     * Получение пользовательских данных
     */
    public function __get(string $name): mixed
    {
        return $this->extra[$name] ?? null;
    }

    /**
     * Маршруты расширений и сайта; маршрут сайта с тем же путём главнее
     */
    public function getRoutes(): array
    {
        $routes = [];
        foreach (ExtensionConfig::getAll() as $config) {
            $routes = array_merge($routes, $config->getRoutes());
        }

        return array_merge($routes, $this->includeFile('routes'));
    }

    /**
     * Подписчики событий расширений и сайта: событие => слушатели всех
     */
    public function getEvents(): array
    {
        $lists = array_map(fn(ExtensionConfig $config) => $config->getEvents(), ExtensionConfig::getAll());
        $lists[] = $this->includeFile('events');

        $events = [];
        foreach ($lists as $list) {
            foreach ($list as $event => $listeners) {
                $events[$event] = array_merge($events[$event] ?? [], $listeners);
            }
        }

        return $events;
    }

    /**
     * Сервисы расширений и сайта по окружениям (all, web, api, cli, dev); сервисы сайта загружаются последними
     * и заменяют сервис расширения с тем же именем в контейнере
     */
    public function getServices(): array
    {
        $lists = array_map(fn(ExtensionConfig $config) => $config->getServices(), ExtensionConfig::getAll());
        $lists[] = $this->includeFile('services');

        $services = [];
        foreach ($lists as $list) {
            foreach ($list as $group => $classes) {
                $services[$group] = array_values(array_unique(array_merge($services[$group] ?? [], $classes)));
            }
        }

        return $services;
    }

    /**
     * Консольные команды ядра, расширений и сайта; провайдер сайта с тем же именем главнее
     */
    public function getCommands(): array
    {
        $commands = [
            'migrate' => \Simflex\Core\DB\Cli\Migrator::class,
            'layout' => \Simflex\Core\Layout\ConsoleLayout::class,
            'cron' => \Simflex\Core\Cron\ConsoleCron::class,
            'site' => \Simflex\Core\Console\ConsoleSite::class,
        ];
        foreach (ExtensionConfig::getAll() as $config) {
            $commands = array_merge($commands, $config->getCommands());
        }

        return array_merge($commands, $this->includeFile('commands'));
    }

    /**
     * Список из файла объявлений сайта ($files), пустой, если файла нет
     */
    /**
     * Путь к логу: $logPath или log/ в корне сайта
     */
    public function getLogPath(): string
    {
        return $this->logPath ?: Container::getPaths()->getRoot('log');
    }

    protected function includeFile(string $name): array
    {
        $file = $this->files[$name] ?? Container::getPaths()->getRoot("provider/$name.php");
        return is_file($file) ? (array)include $file : [];
    }

    /**
     * Загружает данные конфига
     */
    abstract public function load(): void;
}
