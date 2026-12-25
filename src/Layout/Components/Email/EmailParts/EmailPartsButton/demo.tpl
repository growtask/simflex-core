<?php

/**
 * Демо EmailPartsButton: стили и кнопка на всю ширину (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\EmailPartsButtonStyle;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Mail\EmailDemo;

?>
<?php foreach (EmailPartsButtonStyle::cases() as $style): ?>
    <?= EmailDemo::showPart($style->value, EmailPartsButton::drawEmailPartsButton('К заказу', '#', $style)) ?>
<?php endforeach ?>
<?= EmailDemo::showPart('На всю ширину', EmailPartsButton::drawEmailPartsButton('Детали заказа', '#', isWide: true)) ?>
