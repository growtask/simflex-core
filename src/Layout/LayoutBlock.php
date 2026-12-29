<?php

namespace Simflex\Core\Layout;

use Simflex\Core\Admin\Fields\FieldTable;
use Simflex\Core\Admin\Table\FieldDefinition;
use Simflex\Core\Extensions\Content\ContentTemplateBlock;

/**
 * Секция страницы (Layout/Blocks/<Имя>): компонент, который объявляет свои поля для формы страницы.
 *
 * Поля - в getFieldSchema(): `prefix` (своё у каждой секции), `group` (заголовок блока формы) и `items`, где `id` поля
 * совпадает с параметром draw-метода. Шаблон страницы берёт из схемы блок формы, а страница - значения:
 *
 *     new ContentTemplate(name: 'Главная', file: 'index.tpl', params: [Benefits::getFieldBlock()])
 *     Benefits::drawBlock($content['params'])
 *
 * Значение хранится в content.params под именем <prefix>_<id>. Вторая такая же секция на странице получает другой prefix
 * в обоих вызовах.
 *
 * Первое поле блока - переключатель «Показывать на странице». Выключенную секцию drawBlock() не рисует; тексты в полях
 * остаются. Секция, без которой страница бесполезна (список товаров корзины), объявляет REQUIRED: у неё переключателя нет.
 *
 * Секция без готовой серверной логики объявляет TEST_DATA. Её данные лежат в data.php рядом с Layout.php: массив
 * «параметр draw-метода => значение», того же вида, в каком их потом даст логика. На рабочем сайте такой секции нет.
 * Когда логика готова, данные передают в drawBlock(data: ...), а TEST_DATA и data.php удаляют.
 */
abstract class LayoutBlock extends LayoutBase
{
    /** `id` поля переключателя; свои поля секции так называть нельзя */
    public const string FIELD_ENABLED = 'enabled';

    /** Важная секция: выключить нельзя, сохранённое «Выкл.» не учитывается */
    protected const bool REQUIRED = false;

    /** Секция на тестовых данных: видна только в режиме разработки, даже если она важная или включена в админке */
    protected const bool TEST_DATA = false;

    /**
     * Секция страницы: draw-метод со значениями её полей; пустая строка, если секция выключена
     *
     * @param mixed $params content.params страницы
     * @param string $prefix Начало имён полей, как в getFieldBlock()
     * @param array<string, mixed>|\Closure(): array<string, mixed> $data Остальные параметры draw-метода по именам
     *        (данные из базы, className); главнее значений полей. Функция вызывается, только если секция включена, -
     *        запросы к базе делайте в ней
     */
    public static function drawBlock(mixed $params, string $prefix = '', array|\Closure $data = []): string
    {
        if (!static::isEnabled($params, $prefix)) {
            return '';
        }

        $data = $data instanceof \Closure ? $data() : $data;
        // drawBenefits() у Blocks\Benefits\Layout
        $method = 'draw' . basename(str_replace('\\', '/', substr(static::class, 0, (int)strrpos(static::class, '\\'))));

        return static::$method(...array_replace(
            static::getFieldValues($params, $prefix),
            static::TEST_DATA ? static::getTestData() : [],
            $data
        ));
    }

    /**
     * Тестовые данные секции из data.php; вне режима разработки и без файла - пустой массив. Готовая секция, в которой
     * без логики осталась одна часть, берёт отсюда данные этой части: на рабочем сайте часть пустая и не выводится
     *
     * @return array<string, mixed> параметр draw-метода => значение
     */
    public static function getTestData(): array
    {
        $file = TestData::isVisible() ? static::findLayoutFile('data.php') : null;
        $data = $file !== null ? require $file : [];

        return is_array($data) ? $data : [];
    }

    /**
     * Показывать ли секцию: важная - всегда, остальные - пока их не выключили в админке. Секция на тестовых данных -
     * только в режиме разработки
     */
    public static function isEnabled(mixed $params, string $prefix = ''): bool
    {
        if (static::TEST_DATA && !TestData::isVisible()) {
            return false;
        }
        if (static::REQUIRED) {
            return true;
        }
        $name = static::mangleName(static::getBlockSchema($prefix), ['id' => static::FIELD_ENABLED]);

        return (bool)((is_array($params) ? $params : [])[$name] ?? true);
    }

    protected static function getFormSchema(): array
    {
        $schema = static::getFieldSchema();
        if (!static::REQUIRED) {
            array_unshift($schema['items'], [
                'id' => static::FIELD_ENABLED,
                'name' => 'Показывать на странице',
                'type' => 'bool',
                'default' => '1',
            ]);
        }

        return $schema;
    }

    /**
     * Блок формы страницы с полями секции
     *
     * @param string $prefix Начало имён полей; пусто - из схемы
     * @param string $label Заголовок блока; пусто - из схемы
     * @param string $pos Колонка формы: left|right
     * @param string $tab Вкладка формы
     */
    public static function getFieldBlock(
        string $prefix = '',
        string $label = '',
        string $pos = 'left',
        string $tab = ''
    ): ContentTemplateBlock {
        $schema = static::getBlockSchema($prefix, static::getFormSchema());
        $fields = [];
        foreach ($schema['items'] as $field) {
            $fields[] = new FieldDefinition(...static::getFieldArguments(static::describeField($schema, $field)));
        }

        return new ContentTemplateBlock($label !== '' ? $label : $schema['group'], $fields, $pos, $tab, static::TEST_DATA);
    }

    /**
     * Значения полей секции из параметров страницы
     *
     * @param mixed $params content.params: массив «имя поля => значение»; всё остальное - как пустой массив
     * @param string $prefix Начало имён полей, как в getFieldBlock()
     * @return array<string, string|list<array<string, mixed>>> `id` поля => значение: у таблиц - строки, у остальных
     *         полей - строка, переключателя секции нет. Ни разу не сохранённое поле получает значение по умолчанию, очищенное - пустое
     */
    public static function getFieldValues(mixed $params, string $prefix = ''): array
    {
        $schema = static::getBlockSchema($prefix);
        $params = is_array($params) ? $params : [];
        $values = [];
        foreach ($schema['items'] as $field) {
            $value = $params[static::mangleName($schema, $field)] ?? $field['default'] ?? '';
            $values[$field['id']] = is_a(static::findFieldType($field['type']), FieldTable::class, true)
                ? static::decodeTable($value)
                : (is_scalar($value) ? (string)$value : '');
        }

        return $values;
    }

    /**
     * @return array{items: list<array>, group: string, prefix: string}
     */
    private static function getBlockSchema(string $prefix, ?array $schema = null): array
    {
        $schema ??= static::getFieldSchema();
        if ($prefix !== '') {
            $schema['prefix'] = $prefix;
        }

        return $schema;
    }

    /**
     * @return list<array<string, mixed>> Строки поля FieldTable; испорченное значение - пустой список
     */
    private static function decodeTable(mixed $value): array
    {
        $table = is_string($value) ? json_decode($value, true) : null;
        $rows = is_array($table) ? $table['v'] ?? [] : [];

        return is_array($rows) ? array_values(array_filter($rows, is_array(...))) : [];
    }
}
