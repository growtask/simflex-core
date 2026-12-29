<?php

/**
 * Демо секции «Крошки» (витрина Layout\LayoutShowcase, раздел «Секции»); на tablet и mobile секция скрыта
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\PageCrumbs\Layout as PageCrumbs;

?>
<?= PageCrumbs::drawPageCrumbs([
    ['name' => 'Главная', 'link' => '/'],
    ['name' => 'Каталог', 'link' => '/catalog'],
    ['name' => 'Категория', 'link' => '/catalog/category'],
]) ?>
