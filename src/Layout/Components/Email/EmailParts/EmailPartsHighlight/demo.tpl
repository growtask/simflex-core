<?php

/**
 * Демо EmailPartsHighlight: короткое и длинное значение (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHighlight\Layout as EmailPartsHighlight;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Баллы', EmailPartsHighlight::drawEmailPartsHighlight('Начислено баллов', '+500 баллов')) ?>
<?= EmailDemo::showPart('Длинное значение', EmailPartsHighlight::drawEmailPartsHighlight('Причина', 'Нет оригинальной упаковки')) ?>
