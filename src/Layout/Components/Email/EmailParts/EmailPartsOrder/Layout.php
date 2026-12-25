<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsOrder;

use Simflex\Core\Layout\LayoutBase;

/**
 * Письмо о заказе (Figma: E-mail/order): карточка с заголовком, выделенным значением, кнопкой и разделами (доставка,
 * получатель) и карточка состава — миниатюры, итоги и кнопка «Детали заказа». О моделях магазина часть не знает:
 * получает готовые строки, поэтому подходит и для возвратов, и для счёта
 */
class Layout extends LayoutBase
{
    /** Миниатюр в письме: две строки макета. Остальные товары — на странице заказа, Gmail обрезает письма больше 102 КБ */
    public const int MAX_PRODUCTS = 10;

    /**
     * @param string $title Заголовок: «Заказ № 001 оформлен»
     * @param string $status Слово состояния после заголовка: «Получен»
     * @param EmailPartsOrderStatus $statusStyle Цвет слова состояния
     * @param string $highlightValue Выделенное значение; пусто — блок не выводится
     * @param list<array{title: string, rows: array<string, string>}> $sections Разделы первой карточки, rows: иконка
     *        (truck, pin, clock, user) => текст; пустые строки и разделы не выводятся
     * @param list<array{name: string, image?: string, qty?: int, href?: string}> $products Товары; без товаров и итогов
     *        второй карточки нет
     * @param array<string, string> $totals Итоги: название => сумма; последняя строка выделяется
     */
    public static function drawEmailPartsOrder(
        string                $title,
        string                $text,
        string                $status = '',
        EmailPartsOrderStatus $statusStyle = EmailPartsOrderStatus::Default,
        string                $highlightLabel = '',
        string                $highlightValue = '',
        string                $buttonText = '',
        string                $buttonHref = '',
        array                 $sections = [],
        string                $productsTitle = 'Ваш заказ:',
        string                $productsCount = '',
        array                 $products = [],
        array                 $totals = [],
        string                $detailsText = 'Детали заказа',
        string                $detailsHref = '',
    ): string {
        foreach ($sections as $index => $section) {
            $sections[$index]['rows'] = array_filter($section['rows'], static fn(string $row): bool => $row !== '');
        }

        return static::draw([
            'sections' => array_values(array_filter($sections, static fn(array $section): bool => $section['rows'] !== [])),
            'products' => array_slice($products, 0, self::MAX_PRODUCTS),
        ] + compact(
            'title',
            'text',
            'status',
            'statusStyle',
            'highlightLabel',
            'highlightValue',
            'buttonText',
            'buttonHref',
            'productsTitle',
            'productsCount',
            'totals',
            'detailsText',
            'detailsHref',
        ));
    }
}
