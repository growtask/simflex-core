<?php

/**
 * Демо EmailPartsProductList: три товара (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProductList\Layout as EmailPartsProductList;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Подборка', EmailPartsProductList::drawEmailPartsProductList(
    'На этой неделе в избранном',
    'Изменились три товара из избранного: цены снизились, есть новинки.',
    EmailDemo::PRODUCTS,
    'Открыть избранное',
    '#',
)) ?>
