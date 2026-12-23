<?php

/**
 * Демо PromoHeaderTicker: бегущая строка из текстов и ссылок (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTicker\PromoHeaderTickerTheme;
use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTicker\Layout as PromoHeaderTicker;

?>
<h3 class="ui-showcase__subtitle ui-m">Тексты и ссылка</h3>
<div class="ui-showcase__row">
    <?= PromoHeaderTicker::drawPromoHeaderTicker(
        items: ['Бесплатная доставка от 3 000 ₽', 'Скидка 10% на первый заказ', ['text' => 'Весь каталог', 'link' => '#'], 'Рассрочка без переплат'],
        theme: PromoHeaderTickerTheme::from($theme),
        className: 'ui-showcase__fill'
    ) ?>
</div>
