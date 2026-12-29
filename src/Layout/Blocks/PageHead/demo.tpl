<?php

/**
 * Демо секции «Заголовок страницы»: полный вид и только заголовок (витрина Layout\LayoutShowcase, раздел «Секции»)
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\PageHead\Layout as PageHead;

?>
<?= PageHead::drawPageHead('Категория', count: '000 шт.', backLink: '/catalog') ?>
<?= PageHead::drawPageHead('Контакты') ?>
