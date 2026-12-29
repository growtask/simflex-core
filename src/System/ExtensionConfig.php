<?php

namespace Simflex\Core\System;

use Composer\InstalledVersions;
use Simflex\Core\Admin\HeadSlot;
use Simflex\Core\Admin\NoticeSource;
use Simflex\Core\Admin\Handler;
use Simflex\Core\Admin\MenuItem;
use Simflex\Core\Cron\CronJob;
use Simflex\Core\Extensions\Content\ContentTemplate;
use Simflex\Core\Extensions\Content\ContentTemplateBlock;

/**
 * Настройки расширения (composer-пакета Simflex): файл `provider/extensions/<имя>.php` сайта возвращает
 * объект-наследник. Установщик пакетов копирует этот файл из `src/provider/extensions` пакета.
 *
 * Расширение объявляет маршруты, события, сервисы, консольные команды, а также свои компоненты, модули, задачи cron,
 * разделы админки, пункты меню админки, привилегии и шаблоны страниц. Ядро объединяет их с объявлениями сайта; сайт главнее:
 * его наследник класса расширения заменяет сам класс (компонент, модуль, раздел), задача cron с тем же ключом —
 * задачу расширения, а пункты меню и привилегии он меняет в своих `Menu` и `Privilege`.
 */
abstract class ExtensionConfig
{
    public string $name;
    public int $loadOrder;

    protected array $routes = [];
    protected array $services = [];
    protected array $events = [];
    protected array $commands = [];

    /** @var list<class-string<ComponentBase>> компоненты, как в provider/components.php сайта */
    protected array $components = [];

    /** @var list<class-string<ModuleBase>> модули, как в provider/modules.php сайта */
    protected array $modules = [];

    /** @var list<class-string<Handler>> разделы админки, как в Admin/handlers.php сайта */
    protected array $adminHandlers = [];

    /** @var list<class-string<HeadSlot>> слоты верхней части админки (page-head и topbar) */
    protected array $adminHeadSlots = [];

    /** @var list<class-string<NoticeSource>> источники уведомлений админки (под заголовком страницы) */
    protected array $adminNoticeSources = [];

    /**
     * @var array<string, string> разделы витрины компонентов Layout: папка в `src/Layout/Components` пакета => название
     *      (компоненты Catalog/CatalogSearch/CatalogSearchMain - `Simflex\Catalog\Layout\Components\Catalog\CatalogSearch\CatalogSearchMain`)
     */
    protected array $layoutSections = [];

    /**
     * @var list<string> скрипты расширения для всех страниц сайта (не админки): путь от корня пакета. Они слушают события
     *      компонентов и шлют запросы через window.SfServer. На витрине `/ui` не подключаются
     */
    protected array $siteScripts = [];

    /** @var string composer-пакет расширения; пусто - `simflex/<name>` */
    protected string $package = '';

    /** @var list<self>|null загруженные расширения сайта */
    private static ?array $all = null;

    public function getRoutes(): array
    {
        return $this->routes;
    }

    public function getServices(): array
    {
        return $this->services;
    }

    public function getEvents(): array
    {
        return $this->events;
    }

    public function getCommands(): array
    {
        return $this->commands;
    }

    /**
     * @return list<class-string<ComponentBase>>
     */
    public function getComponents(): array
    {
        return $this->components;
    }

    /**
     * @return list<class-string<ModuleBase>>
     */
    public function getModules(): array
    {
        return $this->modules;
    }

    /**
     * @return list<class-string<Handler>>
     */
    public function getAdminHandlers(): array
    {
        return $this->adminHandlers;
    }

    /**
     * @return list<class-string<HeadSlot>>
     */
    public function getAdminHeadSlots(): array
    {
        return $this->adminHeadSlots;
    }

    /**
     * @return list<class-string<NoticeSource>>
     */
    public function getAdminNoticeSources(): array
    {
        return $this->adminNoticeSources;
    }

    /**
     * @return array<string, string> разделы витрины компонентов Layout расширения: папка => название
     */
    public function getLayoutSections(): array
    {
        return $this->layoutSections;
    }

    /**
     * @return string|null папка компонентов Layout пакета (`src/Layout/Components`); null - пакет не установлен
     *                     или папки нет
     */
    public function getLayoutRoot(): ?string
    {
        return $this->getPackageDirectory('src/Layout/Components');
    }

    /**
     * Секции страниц объявлять не нужно: витрина находит их по папкам `Layout/Blocks/<Имя>`
     *
     * @return string|null папка секций страниц пакета (`src/Layout/Blocks`); null - пакет не установлен или папки нет
     */
    public function getLayoutBlocksRoot(): ?string
    {
        return $this->getPackageDirectory('src/Layout/Blocks');
    }

    /**
     * @return list<string> полные пути скриптов расширения для страниц сайта ($siteScripts); файлов, которых нет в пакете, в списке нет
     */
    public function getSiteScripts(): array
    {
        $root = $this->siteScripts ? $this->getPackageDirectory('') : null;

        return $root === null
            ? []
            : array_values(array_filter(array_map(static fn(string $path): string => "$root/$path", $this->siteScripts), is_file(...)));
    }

    /**
     * @param string $path Папка от корня composer-пакета расширения
     * @return string|null Полный путь; null - пакет не установлен или папки нет
     */
    private function getPackageDirectory(string $path): ?string
    {
        $package = $this->package !== '' ? $this->package : 'simflex/' . $this->name;
        if (!InstalledVersions::isInstalled($package)) {
            return null;
        }
        $directory = InstalledVersions::getInstallPath($package) . '/' . $path;

        return is_dir($directory) ? (string)realpath($directory) : null;
    }

    /**
     * Шаблоны страниц расширения, как в provider/templates.php сайта. Шаблон сайта с тем же ключом главнее
     *
     * @return array<string, ContentTemplate> ключ => шаблон; ключ - с именем расширения (catalog_product)
     */
    public function getContentTemplates(): array
    {
        return [];
    }

    /**
     * Блоки полей, которые расширение добавляет в шаблоны ядра и других расширений: его секции на их страницах.
     * Нет такого шаблона - блоки не нужны; шаблон, который сайт объявил сам, не меняется
     *
     * @return array<string, list<ContentTemplateBlock>> ключ шаблона => блоки
     */
    public function getContentTemplateBlocks(): array
    {
        return [];
    }

    /**
     * Задачи cron, как в provider/cron.php сайта
     *
     * @return array<string, CronJob> ключ задачи => задача
     */
    public function getCronJobs(): array
    {
        return [];
    }

    /**
     * Привилегии расширения: добавляются в реестр после привилегий ядра
     *
     * @return array<string, PrivilegeParams> имя => параметры
     */
    public function getPrivileges(): array
    {
        return [];
    }

    /**
     * Пункты меню админки: добавляются в корень меню после пунктов ядра, с подпунктами
     *
     * @return list<MenuItem>
     */
    public function getAdminMenu(): array
    {
        return [];
    }

    /**
     * Расширения сайта (provider/extensions/*.php) в порядке загрузки (loadOrder)
     *
     * @return list<self>
     */
    public static function getAll(): array
    {
        if (self::$all === null) {
            $configs = [];
            foreach (glob(Container::getPaths()->getRoot('provider/extensions/*.php')) ?: [] as $file) {
                $config = include $file;
                if ($config instanceof self) {
                    $configs[] = $config;
                }
            }
            self::$all = static::sort($configs);
        }

        return self::$all;
    }

    /**
     * Сбрасывает загруженные расширения; с аргументом — подменяет их (тесты)
     *
     * @param list<self>|null $configs
     */
    public static function reset(?array $configs = null): void
    {
        self::$all = $configs === null ? null : static::sort($configs);
    }

    /**
     * Классы расширений и сайта одного реестра: класс расширения, который сайт расширил наследником, заменяется им
     *
     * @param list<string> $extension классы из расширений
     * @param list<string> $app классы сайта
     * @return list<string>
     */
    public static function mergeClasses(array $extension, array $app): array
    {
        $extension = array_filter($extension, function (string $class) use ($app) {
            foreach ($app as $appClass) {
                if (is_subclass_of($appClass, $class)) {
                    return false;
                }
            }
            return true;
        });

        return array_values(array_unique(array_merge($extension, $app)));
    }

    /**
     * @param list<self> $configs
     * @return list<self>
     */
    private static function sort(array $configs): array
    {
        usort($configs, fn(self $a, self $b) => ($a->loadOrder ?? 0) <=> ($b->loadOrder ?? 0));
        return $configs;
    }
}
