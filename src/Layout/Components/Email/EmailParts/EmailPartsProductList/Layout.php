<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProductList;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProduct\Layout as EmailPartsProduct;
use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка письма со списком товаров (Figma: E-mail/product-list): подборка избранного, новинки бренда. Строки —
 * EmailPartsProduct, в макете без наличия
 */
class Layout extends LayoutBase
{
    /**
     * @param list<array{name: string, href?: string, image?: string, price?: string, oldPrice?: string, stock?: string}> $products
     */
    public static function drawEmailPartsProductList(
        string $title,
        string $text,
        array  $products,
        string $buttonText = '',
        string $buttonHref = '',
    ): string {
        return static::draw([
            'title' => $title,
            'text' => $text,
            'rows' => array_map(EmailPartsProduct::drawEmailPartsProductRow(...), $products),
            'buttonText' => $buttonText,
            'buttonHref' => $buttonHref,
        ]);
    }
}
