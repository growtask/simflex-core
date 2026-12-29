<?php

namespace Simflex\Core\Layout;

use Simflex\Core\Admin\Fields\FieldTable;
use Simflex\Core\Http\Assets;
use Simflex\Core\System\Buffer;
use Simflex\Core\System\Container;
use Simflex\Core\System\Location;
use Simflex\Core\Http\PageAssets;
use Simflex\Core\Http\View;

/**
 * Компонент вёрстки: класс Layout, шаблон layout.tpl и необязательные style.scss / style.css, script.js в одной
 * директории. Компоненты ядра - Simflex\Core\Layout\Components, сайта - App\Layout (директория Layout/ сайта)
 *
 * Сайт меняет компонент или секцию пакета по одному файлу: Layout/Components/UI/UIBadges/UIBadgesMain/style.scss сайта
 * заменяет style.scss пакета, остальные файлы берутся из пакета, см. findLayoutFile()
 */
abstract class LayoutBase
{
    public const FIELD_STRING = 'string';
    public const FIELD_TEXT = 'text';
    public const FIELD_TABLE = 'table';
    public const FIELD_IMAGE = 'image';
    public const FIELD_FILE = 'file';

    public static array $extraAssets = [];

    protected static array $inputData = [];

    public static function initAssets(): void
    {
        foreach (static::$extraAssets as $asset) {
            if (is_array($asset)) {
                PageAssets::add($asset['file'], $asset['idx'] ?? 100, $asset['type'] ?? null);
                continue;
            }
            PageAssets::add($asset);
        }

        if ($file = static::findLayoutFile('script.js')) {
            $script = Assets::publish($file);
            LayoutManager::useScript($script);
            PageAssets::js($script);
        }

        foreach (['style.css', 'style.scss'] as $name) {
            if ($file = static::findLayoutFile($name)) {
                LayoutManager::useStyle($file);
            }
        }
    }

    /**
     * Возвращает HTML компонента
     */
    public static function draw(array $data = []): string
    {
        // генерируем поля, если запрошено.
        if (LayoutManager::$shouldGenerateFields && empty($data['__no_gen'])) {
            self::$inputData = $data;
            self::generateFields();
        }

        LayoutManager::useLayout(static::class);
        return View::render(static::findLayoutFile('layout.tpl') ?? static::layoutRootDir() . '/layout.tpl', ['data' => $data], static::class);
    }

    protected static function layoutRootDir(): string
    {
        return Buffer::getOrSet('layoutRootDir-' . static::class, function () {
            $ref = new \ReflectionClass(static::class);
            return dirname($ref->getFileName());
        });
    }

    /**
     * Файл компонента: сайта, если он там есть, иначе пакета
     */
    protected static function findLayoutFile(string $name): ?string
    {
        foreach (static::getLayoutDirs() as $dir) {
            if (is_file($dir . '/' . $name)) {
                return $dir . '/' . $name;
            }
        }

        return null;
    }

    /**
     * Папки, в которых ищутся файлы компонента, по порядку:
     * - папка сайта с тем же путём (Layout/Components/…, Layout/Blocks/…). Если в ней есть Layout.php, это самостоятельный
     *   компонент сайта: его файлы рассчитаны на свой класс и компонент пакета не меняют. В админке файлы сайта
     *   не используются, как и его стили;
     * - папка самого класса;
     * - папка компонента пакета, если класс сайта унаследован от него: недостающие файлы берутся оттуда.
     *
     * @return list<string>
     */
    private static function getLayoutDirs(): array
    {
        $isAdmin = Container::getLocation() === Location::Admin;
        return Buffer::getOrSet('layoutDirs-' . static::class . ($isAdmin ? '-admin' : ''), static function () use ($isAdmin) {
            $own = static::layoutRootDir();
            $path = self::getLayoutPath(static::class);
            if ($path === null) {
                return [$own];
            }

            $dirs = [$own];
            $site = Container::getPaths()->getRoot('Layout/' . $path);
            if (!$isAdmin && is_dir($site) && !is_file($site . '/Layout.php')) {
                array_unshift($dirs, $site);
            }
            foreach (class_parents(static::class) as $parent) {
                if (self::getLayoutPath($parent) === $path) {
                    $dirs[] = dirname((string)new \ReflectionClass($parent)->getFileName());
                }
            }

            return $dirs;
        });
    }

    /**
     * @return string|null Путь компонента внутри Layout: Components/UI/UIBadges/UIBadgesMain, Blocks/Benefits;
     *         null - класс лежит не там
     */
    private static function getLayoutPath(string $class): ?string
    {
        return preg_match('/\\\\Layout\\\\((?:Components|Blocks)\\\\.+)\\\\Layout$/', $class, $match)
            ? str_replace('\\', '/', $match[1])
            : null;
    }

    protected static function getFieldSchema(): array
    {
        // заглушка.

        // структура элементов:
        // - name: имя
        // - id: id имени
        // - type: тип поля
        // - default: значение поля по умолчанию
        // - columns: колонки поля table, список FieldTable::makeStruct()
        // - params: дополнительные параметры поля, аргументы FieldDefinition
        return [
            'items' => [],
            'group' => '',
            'prefix' => '',
        ];
    }

    /**
     * Схема полей, какой она попадает в форму страницы: LayoutBlock добавляет в неё переключатель секции
     */
    protected static function getFormSchema(): array
    {
        return static::getFieldSchema();
    }

    /**
     * Собирает поля схемы макета в LayoutManager::$generatedFields: поля шаблона страницы
     * объявляются в коде (provider/templates.php), ./sf layout/generate выводит их кодом для вставки туда
     */
    protected static function generateFields(): void
    {
        $schema = static::getFormSchema();
        if (self::$inputData['__group'] ?? false) {
            $schema['group'] = self::$inputData['__group'];
        }

        if (self::$inputData['__prefix'] ?? false) {
            $schema['prefix'] = self::$inputData['__prefix'];
        }

        foreach ($schema['items'] as $field) {
            $group = (string)($field['group'] ?? $schema['group']);
            LayoutManager::$generatedFields[$group][] = self::describeField($schema, $field);
        }
    }

    /**
     * Поле схемы с полным именем и классом
     *
     * @return array{name: string, label: string, class: string, default: string, params: array}
     */
    protected static function describeField(array $schema, array $field): array
    {
        $params = $field['params'] ?? [];
        if (isset($field['columns'])) {
            $params['params']['struct'] = FieldTable::makeValue([], $field['columns']);
        }

        return [
            'name' => self::mangleName($schema, $field),
            'label' => (string)$field['name'],
            'class' => self::findFieldType($field['type']),
            'default' => (string)($field['default'] ?? ''),
            'params' => $params,
        ];
    }

    /**
     * Именованные аргументы FieldDefinition из описания поля (describeField()); параметры можно писать в snake_case
     *
     * @return array<string, mixed>
     */
    public static function getFieldArguments(array $field): array
    {
        $arguments = ['name' => $field['name'], 'class' => $field['class'], 'label' => $field['label']];
        if ($field['default'] !== '') {
            $arguments['defaultValue'] = $field['default'];
        }
        foreach ($field['params'] as $key => $value) {
            $arguments[lcfirst(str_replace('_', '', ucwords((string)$key, '_')))] = $value;
        }

        return $arguments;
    }

    protected static function mangleName(array $schema, array $field): string
    {
        return $schema['prefix'] . '_' . $field['id'];
    }

    protected static function findFieldType(string $type): string
    {
        if (str_contains($type, '\\')) {
            return ltrim($type, '\\');
        }

        return 'Simflex\\Core\\Admin\\Fields\\Field' . ucfirst($type);
    }
}
