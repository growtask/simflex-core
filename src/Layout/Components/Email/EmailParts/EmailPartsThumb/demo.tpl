<?php

/**
 * Демо EmailPartsThumb: заглушка, количество (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsThumb\Layout as EmailPartsThumb;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('С количеством', EmailPartsThumb::drawEmailPartsThumb('Наушники X2', qty: 10)) ?>
<?= EmailDemo::showPart('Без количества', EmailPartsThumb::drawEmailPartsThumb('Наушники X2')) ?>
