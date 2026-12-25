<?php

/**
 * Демо EmailPartsHeader: с подписью и без неё (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHeader\Layout as EmailPartsHeader;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('С подписью', EmailPartsHeader::drawEmailPartsHeader(EmailDemo::LAYOUT['siteName'], EmailDemo::LAYOUT['tagline'])) ?>
<?= EmailDemo::showPart('Без подписи', EmailPartsHeader::drawEmailPartsHeader(EmailDemo::LAYOUT['siteName'], '')) ?>
