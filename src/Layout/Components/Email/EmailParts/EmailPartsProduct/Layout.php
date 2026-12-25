<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProduct;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Карточка письма с товаром (Figma: E-mail/product): заголовок, текст, товар и кнопка — снова в наличии, цена снизилась,
 * брошенная корзина. Строку товара берёт и EmailPartsProductList
 */
class Layout extends LayoutBase
{
    /**
     * @param array{name: string, href?: string, image?: string, price?: string, oldPrice?: string, stock?: string} $product
     *        Цены — готовые строки («11 900 ₽»); stock — строка о наличии
     */
    public static function drawEmailPartsProduct(
        string $title,
        string $text,
        array  $product,
        string $buttonText = '',
        string $buttonHref = '',
    ): string {
        return static::draw([
            'title' => $title,
            'text' => $text,
            'product' => static::normalize($product),
            'buttonText' => $buttonText,
            'buttonHref' => $buttonHref,
            'isRow' => false,
        ]);
    }

    /**
     * Строка товара без карточки: миниатюра, название, цены и наличие
     *
     * @param array{name: string, href?: string, image?: string, price?: string, oldPrice?: string, stock?: string} $product
     */
    public static function drawEmailPartsProductRow(array $product): string
    {
        return static::draw(['product' => static::normalize($product), 'isRow' => true]);
    }

    /**
     * @param array<string, string> $product
     * @return array{name: string, href: string, image: string, price: string, oldPrice: string, stock: string}
     */
    protected static function normalize(array $product): array
    {
        return [
            'name' => $product['name'] ?? '',
            'href' => EmailStyle::getUrl($product['href'] ?? ''),
            'image' => $product['image'] ?? '',
            'price' => $product['price'] ?? '',
            'oldPrice' => $product['oldPrice'] ?? '',
            'stock' => $product['stock'] ?? '',
        ];
    }
}
