<?php

/**
 * Демо InfoNavList: обе группы с линией и по одной группе (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoNav\InfoNavList\InfoNavListTheme;
use Simflex\Core\Layout\Components\Info\InfoNav\InfoNavList\Layout as InfoNavList;

$navTheme = InfoNavListTheme::from($theme);
$pages = [
    ['text' => 'Вопросы и ответы', 'href' => '#faq', 'active' => true],
    ['text' => 'Доставка и оплата', 'href' => '#delivery'],
    ['text' => 'Возврат и обмен', 'href' => '#returns'],
    ['text' => 'Бонусная программа', 'href' => '#bonus'],
    ['text' => 'Правила акций', 'href' => '#promo'],
];
$links = [
    ['text' => 'Политика конфиденциальности', 'href' => '#policy'],
    ['text' => 'Публичная оферта', 'href' => '#offer'],
    ['text' => 'Пользовательское соглашение', 'href' => '#terms'],
    ['text' => 'Согласия', 'href' => '#consent'],
    ['text' => 'Политика cookie', 'href' => '#cookies'],
];

?>
<div style="max-width: 320px">
    <?= InfoNavList::drawInfoNavList(pages: $pages, links: $links, theme: $navTheme) ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Только одна группа</h3>
<div style="max-width: 320px">
    <?= InfoNavList::drawInfoNavList(links: array_slice($links, 0, 3), theme: $navTheme, label: 'Документы') ?>
</div>
