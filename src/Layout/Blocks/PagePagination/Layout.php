<?php

namespace Simflex\Core\Layout\Blocks\PagePagination;

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavPagination\Layout as Pagination;
use Simflex\Core\Layout\Components\UI\UISeparator\Layout as Separator;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Пагинация» (Figma: Template, pagination): черта, номера страниц и переход по номеру под списком. Номера -
 * обычные ссылки и работают без JavaScript. На tablet и mobile перехода по номеру по макету нет.
 */
class Layout extends LayoutBlock
{
    protected const bool REQUIRED = true;

    /**
     * @param int $page Текущая страница, с 1
     * @param int $pageCount Число страниц
     * @param string $urlPattern Адрес страницы списка со всеми его фильтрами, вместо номера {page}: /catalog?sort=price&page={page}
     * @param int $urlPageOffset Смещение номера в адресе: -1 - страницы в адресе с нуля
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     * @return string HTML; пустая строка, если страница одна
     */
    public static function drawPagePagination(
        int    $page = 1,
        int    $pageCount = 1,
        string $urlPattern = '?page={page}',
        int    $urlPageOffset = 0,
        string $className = '',
        array  $attributes = []
    ): string {
        if ($pageCount <= 1) {
            return '';
        }
        $line = Separator::drawUISeparator();
        $pagination = Pagination::drawBaseNavPagination($page, $pageCount, $urlPattern, urlPageOffset: $urlPageOffset);

        return static::draw(compact('line', 'pagination', 'className', 'attributes'));
    }
}
