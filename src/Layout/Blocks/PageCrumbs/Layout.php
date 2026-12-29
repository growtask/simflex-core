<?php

namespace Simflex\Core\Layout\Blocks\PageCrumbs;

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavBreadcrumbs\Layout as Crumbs;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Крошки» (Figma: Template, breadcrumbs): путь к странице над заголовком. На tablet и mobile по макету её нет.
 *
 * Путь собирает Extensions\Breadcrumbs\Breadcrumbs::getTrail(), его передаёт шаблон страницы.
 */
class Layout extends LayoutBlock
{
    /**
     * @param list<array{name: string, link?: string}> $items Путь от главной к текущей странице; главную («/») показывает
     *        кнопка с домиком
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     * @return string HTML; пустая строка, если кроме главной пунктов нет
     */
    public static function drawPageCrumbs(array $items = [], string $className = '', array $attributes = []): string
    {
        $items = array_values(array_filter($items, static fn($item) => ($item['link'] ?? '') !== '/'));
        if (!$items) {
            return '';
        }
        $crumbs = Crumbs::drawBaseNavBreadcrumbs($items);

        return static::draw(compact('crumbs', 'className', 'attributes'));
    }

    protected static function getFieldSchema(): array
    {
        return ['group' => 'Крошки', 'prefix' => 'page_crumbs', 'items' => []];
    }
}
