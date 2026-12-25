<?php

/**
 * Демо EmailPartsActions: две кнопки и одна (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsActions\Layout as EmailPartsActions;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Две кнопки', EmailPartsActions::drawEmailPartsActions(EmailDemo::LAYOUT['actions'])) ?>
<?= EmailDemo::showPart('Одна кнопка', EmailPartsActions::drawEmailPartsActions([['text' => 'Мой аккаунт', 'href' => '#']])) ?>
