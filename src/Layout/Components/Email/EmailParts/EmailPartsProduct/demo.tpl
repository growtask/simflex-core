<?php

/**
 * Демо EmailPartsProduct: со скидкой и наличием (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProduct\Layout as EmailPartsProduct;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Товар со скидкой', EmailPartsProduct::drawEmailPartsProduct(
    'Цена снизилась',
    'Товар из избранного подешевел.',
    EmailDemo::PRODUCTS[0] + ['stock' => 'В наличии'],
    'К товару',
    '#',
)) ?>
