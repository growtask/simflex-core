<?php

/**
 * Демо EmailPartsLegal: с реквизитами (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLegal\Layout as EmailPartsLegal;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Реквизиты', EmailPartsLegal::drawEmailPartsLegal(EmailDemo::LAYOUT['siteName'], EmailDemo::LAYOUT['requisites'], EmailDemo::LAYOUT['year'])) ?>
