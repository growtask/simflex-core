<?php

/**
 * Демо PromoHeaderStatic: строка над шапкой с кнопкой и без, закрытие не запоминается (витрина Layout\LayoutShowcase).
 * Кнопка в макете есть только на fullhd и hd; размеры Figma задаёт ширина окна
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderStatic\PromoHeaderStaticTheme;
use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderStatic\Layout as PromoHeaderStatic;

$staticTheme = PromoHeaderStaticTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">С кнопкой</h3>
<div class="ui-showcase__row">
    <?= PromoHeaderStatic::drawPromoHeaderStatic(text: 'Скидка 20% на весь каталог до конца месяца', buttonText: 'В каталог', buttonLink: '#', theme: $staticTheme, remember: false, className: 'ui-showcase__fill') ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Только текст</h3>
<div class="ui-showcase__row">
    <?= PromoHeaderStatic::drawPromoHeaderStatic(text: 'Доставка по городу бесплатно при заказе от 3 000 ₽', theme: $staticTheme, remember: false, className: 'ui-showcase__fill') ?>
</div>
