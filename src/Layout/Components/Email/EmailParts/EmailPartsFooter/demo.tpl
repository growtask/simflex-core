<?php

/**
 * Демо EmailPartsFooter: все данные и только контакты (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsFooter\Layout as EmailPartsFooter;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Все данные', EmailPartsFooter::drawEmailPartsFooter(
    EmailDemo::LAYOUT['phone'],
    EmailDemo::LAYOUT['email'],
    EmailDemo::LAYOUT['socials'],
    EmailDemo::LAYOUT['links'],
)) ?>
<?= EmailDemo::showPart('Только контакты', EmailPartsFooter::drawEmailPartsFooter(
    EmailDemo::LAYOUT['phone'],
    EmailDemo::LAYOUT['email'],
    [],
    [],
)) ?>
