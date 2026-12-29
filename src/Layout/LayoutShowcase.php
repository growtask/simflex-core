<?php

namespace Simflex\Core\Layout;

use Simflex\Core\Http\View;
use Simflex\Core\System\Container;
use Simflex\Core\System\ExtensionConfig;

/**
 * Витрина компонентов Layout: находит компоненты с демо и рисует демо в темах.
 *
 * Файл витрины лежит в папке компонента рядом с Layout.php и layout.tpl:
 * - demo.tpl - все варианты компонента (стили, размеры, состояния) в теме $theme ('light' или 'dark').
 * Компоненты ищутся в Layout/Components ядра, в src/Layout/Components расширений (разделы, которые расширение
 * объявило в ExtensionConfig::$layoutSections, например Catalog) и в Layout/Components сайта. Компонент сайта с тем
 * же путём (UI/UIBadges/UIBadgesMain, Catalog/CatalogSearch/CatalogSearchMain) переопределяет компонент ядра или расширения: его demo.tpl заменяет ядровый. Если у сайта
 * его нет, берётся файл ядра. Заменённые сайтом layout.tpl, стили и скрипт он показывает, а свой класс сайта (Layout.php) -
 * нет: для него добавьте в сайт свой demo.tpl.
 * Секции страниц (раздел «Секции», ключ Blocks/Benefits) ищутся так же, но в Layout/Blocks ядра, расширений и сайта:
 * раздел общий для всех пакетов, объявлять секции не нужно, описаний Figma у них нет.
 * Витрина (страница) живёт в шаблоне сайта и работает только в режиме разработки.
 */
class LayoutShowcase
{
    /** Имя файла демо в папке компонента */
    public const DEMO_FILE = 'demo.tpl';

    /** Файлы сайта, по которым видно, что он меняет компонент: хватает одного */
    protected const array SITE_FILES = ['Layout.php', self::DEMO_FILE, 'layout.tpl', 'style.scss', 'style.css', 'script.js'];

    /** Раздел секций страниц: папка Layout/Blocks ядра, расширений и сайта */
    public const SECTION_BLOCKS = 'Blocks';

    /** Разделы витрины ядра: папка в Layout/Components (секции - Layout/Blocks) => название; разделы расширений - getSections() */
    public const SECTIONS = ['UI' => 'UI-компоненты', 'Parts' => 'Части страниц', 'Base' => 'Базовые компоненты', 'Services' => 'Услуги', 'Promo' => 'Промо', 'Info' => 'Информация', 'Email' => 'Письма', self::SECTION_BLOCKS => 'Секции'];

    /** Названия групп (папок блоков), которые отличаются от имени папки */
    public const GROUP_TITLES = ['Other' => 'Прочее (нет в Figma)'];

    /** Темы витрины: значение темы компонентов => название */
    public const THEMES = ['light' => 'Светлая', 'dark' => 'Тёмная'];

    /** Источник файла: ядро */
    public const SOURCE_CORE = 'core';

    /** Источник файла: сайт */
    public const SOURCE_SITE = 'site';

    /** Пакет компонента: ядро (иначе - имя расширения) */
    public const PACKAGE_CORE = 'core';

    /**
     * Разделы витрины: ядра, затем расширений в порядке загрузки
     *
     * @return array<string, string> Папка => название
     */
    public static function getSections(): array
    {
        $sections = static::SECTIONS;
        foreach (static::packages() as $section => $package) {
            $sections[$section] ??= $package['title'];
        }

        return $sections;
    }

    /**
     * Находит компоненты раздела, у которых есть демо (в ядре или в сайте)
     *
     * @param string|null $section Раздел (ключ getSections()); null - все разделы
     * @return array<string, array{
     *     key: string, section: string, group: string, name: string, package: string, root: string,
     *     inCore: bool, inSite: bool, overrides: bool,
     *     demo: string|null, demoSource: string|null
     * }> Ключ - путь папки компонента от Layout/Components (UI/UIBadges/UIBadgesMain), в порядке страниц Figma (figma-docs.php ядра,
     *    затем расширений), затем по алфавиту. inCore - компонент есть в пакете (ядре или расширении `package`),
     *    root - папка компонентов этого пакета
     */
    public static function getComponents(?string $section = null): array
    {
        $sections = static::getSections();
        $core = [];
        foreach (static::roots() as $root) {
            $core += static::scan($root['root'], $root['sections']);
        }
        foreach (static::blockRoots() as $root) {
            $core += static::scan($root, [static::SECTION_BLOCKS]);
        }
        $site = static::scan(static::siteRoot(), array_diff(array_keys($sections), [static::SECTION_BLOCKS]), static::SITE_FILES)
            + static::scan(static::siteRoot(static::SECTION_BLOCKS), [static::SECTION_BLOCKS], static::SITE_FILES);
        $components = [];
        foreach (array_keys($core + $site) as $key) {
            $sectionKey = strstr($key, '/', true);
            if (!isset($sections[$sectionKey]) || ($section !== null && $section !== $sectionKey)) {
                continue;
            }
            $demo = static::pick($key, static::DEMO_FILE, isset($core[$key]), isset($site[$key]));
            if ($demo === null) {
                continue;
            }
            $group = dirname($key) === $sectionKey ? '' : substr(dirname($key), strlen($sectionKey) + 1);
            $components[$key] = [
                'key' => $key,
                'section' => $sectionKey,
                'group' => $group,
                'name' => basename($key),
                'package' => static::packageOf($key),
                'root' => static::packageRoot($key),
                'inCore' => isset($core[$key]),
                'inSite' => isset($site[$key]),
                'overrides' => isset($core[$key]) && isset($site[$key]),
                'demo' => $demo[0],
                'demoSource' => $demo[1],
            ];
        }
        // порядок как на страницах Figma (его задают figma-docs.php), затем остальные по алфавиту, секции страниц - последними
        $figmaOrder = array_flip(array_keys(static::getAllFigmaDocs()));
        uksort($components, static fn(string $left, string $right): int => [
            static::isBlock($left),
            $figmaOrder[$left] ?? PHP_INT_MAX,
            strtolower($left),
        ] <=> [static::isBlock($right), $figmaOrder[$right] ?? PHP_INT_MAX, strtolower($right)]);

        return $components;
    }

    /**
     * @param string $key Ключ компонента из getComponents()
     * @return array<string, mixed>|null Описание компонента или null, если такого нет
     */
    public static function getComponent(string $key): ?array
    {
        return static::getComponents()[$key] ?? null;
    }

    /**
     * Рисует демо компонента в теме
     *
     * @param string $key Ключ компонента
     * @param string $theme Тема: ключ THEMES
     * @return string HTML демо; пустая строка, если компонента, демо или темы нет; при ошибке - её описание
     */
    public static function renderDemo(string $key, string $theme): string
    {
        return static::renderFile($key, 'demo', $theme);
    }

    /**
     * Файлы папки компонента в ядре и в сайте
     *
     * @param string $key Ключ компонента
     * @return array<string, array{name: string, core: string|null, site: string|null, status: string}>
     *         Статус: core - только ядро, site - добавлен сайтом, replaced - сайт заменил файл ядра
     */
    public static function getFiles(string $key): array
    {
        $core = static::listFiles(static::packageRoot($key) . '/' . $key);
        $site = static::listFiles(static::siteRoot($key) . '/' . $key);
        $names = array_unique(array_merge(array_keys($core), array_keys($site)));
        sort($names, SORT_NATURAL | SORT_FLAG_CASE);
        $files = [];
        foreach ($names as $name) {
            $files[$name] = [
                'name' => $name,
                'core' => $core[$name] ?? null,
                'site' => $site[$name] ?? null,
                'status' => match (true) {
                    isset($core[$name], $site[$name]) => 'replaced',
                    isset($site[$name]) => 'site',
                    default => 'core',
                },
            ];
        }

        return $files;
    }

    /**
     * Краткие инструкции компонента из Figma (описания наборов страницы UI)
     *
     * @param string $key Ключ компонента
     * @return list<array{set: string, what: string, why: string, how: string, limits: string}>
     *         Пустой список, если у компонента нет набора в Figma
     */
    public static function getFigmaDocs(string $key): array
    {
        return static::getAllFigmaDocs()[$key] ?? [];
    }

    /**
     * Инструкции из Figma всех компонентов: figma-docs.php ядра и src/Layout/figma-docs.php расширений
     *
     * @return array<string, list<array{set: string, what: string, why: string, how: string, limits: string}>>
     *         Ключ - компонент (UI/UIBadges/UIBadgesMain)
     */
    public static function getAllFigmaDocs(): array
    {
        $all = [];
        $files = [__DIR__ . '/figma-docs.php'];
        foreach (static::roots() as $root) {
            if ($root['package'] !== static::PACKAGE_CORE && is_file(dirname($root['root']) . '/figma-docs.php')) {
                $files[] = dirname($root['root']) . '/figma-docs.php';
            }
        }
        foreach ($files as $file) {
            foreach (require $file as $key => $rows) {
                foreach ($rows as [$set, $what, $why, $how, $limits]) {
                    $all[$key][] = ['set' => $set, 'what' => $what, 'why' => $why, 'how' => $how, 'limits' => $limits];
                }
            }
        }

        return $all;
    }

    protected static function coreRoot(): string
    {
        return __DIR__ . '/Components';
    }

    /**
     * Разделы расширений с компонентами в пакете
     *
     * @return array<string, array{package: string, title: string, root: string}> Раздел => расширение, название,
     *         папка компонентов пакета
     */
    protected static function packages(): array
    {
        // кэш по набору загруженных расширений (тесты подменяют их ExtensionConfig::reset())
        static $cache = [];
        $extensions = ExtensionConfig::getAll();
        $cacheKey = implode(',', array_map('spl_object_id', $extensions));
        if (isset($cache[$cacheKey])) {
            return $cache[$cacheKey];
        }
        $packages = [];
        foreach ($extensions as $extension) {
            $root = $extension->getLayoutRoot();
            foreach ($root === null ? [] : $extension->getLayoutSections() as $section => $title) {
                if (!isset(static::SECTIONS[$section])) {
                    $packages[$section] ??= ['package' => $extension->name, 'title' => $title, 'root' => $root];
                }
            }
        }

        return $cache[$cacheKey] = $packages;
    }

    /**
     * Папки компонентов пакетов: ядро, затем расширения
     *
     * @return list<array{package: string, root: string, sections: list<string>}>
     */
    protected static function roots(): array
    {
        $roots = [
            static::PACKAGE_CORE => [
                'package' => static::PACKAGE_CORE,
                'root' => static::coreRoot(),
                'sections' => array_values(array_diff(array_keys(static::SECTIONS), [static::SECTION_BLOCKS])),
            ],
        ];
        foreach (static::packages() as $section => $package) {
            $roots[$package['package']] ??= ['package' => $package['package'], 'root' => $package['root'], 'sections' => []];
            $roots[$package['package']]['sections'][] = $section;
        }

        return array_values($roots);
    }

    /**
     * @param string $key Ключ компонента или секции
     * @return bool Это секция страницы (Blocks/Benefits)
     */
    public static function isBlock(string $key): bool
    {
        return $key === static::SECTION_BLOCKS || str_starts_with($key, static::SECTION_BLOCKS . '/');
    }

    /**
     * Папки Layout пакетов, в которых есть секции (Layout/Blocks): ядро, затем расширения в порядке загрузки
     *
     * @return array<string, string> Пакет => папка, от которой считается ключ секции
     */
    protected static function blockRoots(): array
    {
        $roots = [static::PACKAGE_CORE => __DIR__];
        foreach (ExtensionConfig::getAll() as $extension) {
            $root = $extension->getLayoutBlocksRoot();
            if ($root !== null) {
                $roots[$extension->name] = dirname($root);
            }
        }

        return $roots;
    }

    /** Пакет компонента или секции: PACKAGE_CORE или имя расширения */
    protected static function packageOf(string $key): string
    {
        if (static::isBlock($key)) {
            foreach (static::blockRoots() as $package => $root) {
                if (is_dir($root . '/' . $key)) {
                    return $package;
                }
            }
        }

        return static::packages()[explode('/', $key)[0]]['package'] ?? static::PACKAGE_CORE;
    }

    /** Папка пакета, от которой считается ключ: Layout/Components, у секций - Layout */
    protected static function packageRoot(string $key): string
    {
        if (static::isBlock($key)) {
            return static::blockRoots()[static::packageOf($key)];
        }

        return static::packages()[explode('/', $key)[0]]['root'] ?? static::coreRoot();
    }

    /** Папка сайта, от которой считается ключ: Layout/Components, у секций - Layout */
    protected static function siteRoot(string $key = ''): string
    {
        return Container::getPaths()->getRoot(static::isBlock($key) ? 'Layout' : 'Layout/Components');
    }

    /**
     * Папки компонентов разделов витрины
     *
     * @param list<string> $sections Разделы (папки в корне)
     * @param list<string> $names Файлы, по которым папка считается компонентом
     * @return array<string, true> Ключ - путь папки от корня компонентов
     */
    protected static function scan(string $root, array $sections, array $names = ['Layout.php', self::DEMO_FILE]): array
    {
        $keys = [];
        foreach ($sections as $section) {
            if (!is_dir($root . '/' . $section)) {
                continue;
            }
            $iterator = new \RecursiveIteratorIterator(
                new \RecursiveDirectoryIterator($root . '/' . $section, \FilesystemIterator::SKIP_DOTS)
            );
            /** @var \SplFileInfo $file */
            foreach ($iterator as $file) {
                if (in_array($file->getFilename(), $names, true)) {
                    $keys[str_replace('\\', '/', substr($file->getPath(), strlen($root) + 1))] = true;
                }
            }
        }

        return $keys;
    }

    /**
     * Файл витрины компонента: сайтовый заменяет ядровый
     *
     * @return array{0: string, 1: string}|null Путь файла и его источник (SOURCE_*)
     */
    protected static function pick(string $key, string $name, bool $inCore, bool $inSite): ?array
    {
        $site = static::siteRoot($key) . '/' . $key . '/' . $name;
        if ($inSite && is_file($site)) {
            return [$site, static::SOURCE_SITE];
        }
        $core = static::packageRoot($key) . '/' . $key . '/' . $name;
        if ($inCore && is_file($core)) {
            return [$core, static::SOURCE_CORE];
        }

        return null;
    }

    /**
     * @return array<string, string> Имя файла => путь (только файлы, без вложенных папок)
     */
    protected static function listFiles(string $directory): array
    {
        $files = [];
        foreach (is_dir($directory) ? (scandir($directory) ?: []) : [] as $name) {
            if (is_file($directory . '/' . $name)) {
                $files[$name] = $directory . '/' . $name;
            }
        }

        return $files;
    }

    protected static function renderFile(string $key, string $kind, string $theme): string
    {
        $file = static::getComponent($key)[$kind] ?? null;
        if ($file === null || !isset(static::THEMES[$theme])) {
            return '';
        }
        $level = ob_get_level();
        try {
            return View::render($file, ['theme' => $theme]);
        } catch (\Throwable $exception) {
            while (ob_get_level() > $level) {
                ob_end_clean();
            }

            return '<p class="ui-showcase__error">Не удалось нарисовать (' . htmlspecialchars($kind) . '): '
                . htmlspecialchars($exception->getMessage()) . '. Если компонент переопределён в сайте, '
                . 'добавьте в его папку свой ' . htmlspecialchars($kind) . '.tpl.</p>';
        }
    }
}
