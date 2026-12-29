<?php

namespace Simflex\Core\Layout\Blocks\SeoText;

use Simflex\Core\Layout\Components\Base\BaseSeo\BaseSeoMain\Layout as Seo;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «SEO-текст» (Figma: Template, seo/main): до трёх колонок с заголовком и текстом, «Читать далее» и популярные
 * запросы. Отступы и поля страницы - у самого компонента BaseSeoMain.
 */
class Layout extends LayoutBlock
{
    /**
     * @param string $title1 Заголовок первой колонки
     * @param string $text1 Текст первой колонки, HTML редактора
     * @param string $title2 Заголовок второй колонки
     * @param string $text2 Текст второй колонки, HTML редактора
     * @param list<array{title?: string, text?: string}> $columns Колонки не из полей страницы (у категории); главнее полей
     * @param list<array{name: string, link: string}> $tags Популярные запросы
     * @param string $className Дополнительные CSS-классы секции
     * @return string HTML; пустая строка, если ни в одной колонке нет текста
     */
    public static function drawSeoText(
        string $title1 = '',
        string $text1 = '',
        string $title2 = '',
        string $text2 = '',
        array  $columns = [],
        array  $tags = [],
        string $className = ''
    ): string {
        $columns = $columns ?: [['title' => $title1, 'text' => $text1], ['title' => $title2, 'text' => $text2]];
        // редактор сохраняет очищенное поле как <p></p> или <p>&nbsp;</p>
        $hasText = static fn($column) => trim(
            str_replace("\u{a0}", ' ', html_entity_decode(strip_tags((string)($column['text'] ?? ''), '<img><iframe><video>')))
        ) !== '';
        $columns = array_values(array_filter($columns, $hasText));

        return $columns ? Seo::drawBaseSeoMain($columns, $tags, className: $className) : '';
    }

    protected static function getFieldSchema(): array
    {
        $editor = ['editor_full' => true];

        return [
            'group' => 'SEO-текст',
            'prefix' => 'seo_text',
            'items' => [
                ['id' => 'title1', 'name' => 'Заголовок 1', 'type' => static::FIELD_STRING],
                ['id' => 'text1', 'name' => 'Текст 1', 'type' => static::FIELD_TEXT, 'params' => $editor],
                ['id' => 'title2', 'name' => 'Заголовок 2', 'type' => static::FIELD_STRING],
                ['id' => 'text2', 'name' => 'Текст 2', 'type' => static::FIELD_TEXT, 'params' => $editor],
            ],
        ];
    }
}
