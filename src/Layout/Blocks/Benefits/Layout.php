<?php

namespace Simflex\Core\Layout\Blocks\Benefits;

use Simflex\Core\Admin\Fields\FieldTable;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitSize;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\Layout as Benefit;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Преимущества» (Figma: Template, features): заголовок и сетка преимуществ в 4 / 4 / 2 / 1 колонки.
 *
 * Поля страницы, отступы и заголовок - каркас ядра (.page-section, styles/utils/_page.scss).
 */
class Layout extends LayoutBlock
{
    /**
     * @param string $title Заголовок секции; пустой не выводится
     * @param array<int,array{title?:string,text?:string,icon?:string,number?:string,link?:array,badge?:string}> $items
     *        Преимущества, ключи как у BaseItemsBenefit::drawBaseItemsBenefitList(); линии у знака по макету нет,
     *        вернуть её - ключ line => true
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     * @return string HTML; пустая строка, если преимуществ нет: заголовок без содержимого не нужен
     */
    public static function drawBenefits(
        string $title = '',
        array  $items = [],
        string $className = '',
        array  $attributes = []
    ): string {
        $list = Benefit::drawBaseItemsBenefitList(
            items: array_map(static fn($item) => is_array($item) ? $item + ['line' => false] : $item, $items),
            className: 'benefits__list',
            size: BaseItemsBenefitSize::Medium
        );
        if ($list === '') {
            return '';
        }

        return static::draw(compact('title', 'list', 'className', 'attributes'));
    }

    protected static function getFieldSchema(): array
    {
        return [
            'group' => 'Преимущества',
            'prefix' => 'benefits',
            'items' => [
                ['id' => 'title', 'name' => 'Заголовок', 'type' => static::FIELD_STRING],
                ['id' => 'items', 'name' => 'Преимущества', 'type' => static::FIELD_TABLE, 'columns' => [
                    FieldTable::makeStruct('title', 'text', 'Заголовок'),
                    FieldTable::makeStruct('text', 'text', 'Текст'),
                    FieldTable::makeStruct('icon', 'text', 'Иконка (имя из спрайта)'),
                ]],
            ],
        ];
    }
}
