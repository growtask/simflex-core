<?php

/**
 * Демо EmailPartsUnsubscribe: со ссылкой и без неё (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsUnsubscribe\Layout as EmailPartsUnsubscribe;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Со ссылкой', EmailPartsUnsubscribe::drawEmailPartsUnsubscribe(EmailDemo::LAYOUT['siteName'], '#')) ?>
<?= EmailDemo::showPart('Без ссылки', EmailPartsUnsubscribe::drawEmailPartsUnsubscribe(EmailDemo::LAYOUT['siteName'])) ?>
