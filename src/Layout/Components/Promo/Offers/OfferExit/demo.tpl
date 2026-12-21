<?php

/**
 * Демо OfferExit: desktop и mobile (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferExit\Layout as OfferExit;
use Simflex\Core\Layout\Components\Promo\Offers\OfferExit\OfferExitStyle;
use Simflex\Core\Layout\Components\Promo\Offers\OfferExit\OfferExitTheme;

$args = [
    'title' => 'Постойте! Скидка 10%',
    'text' => 'Промокод на первый заказ действует 24 часа.',
    'coupon' => ['code' => 'WELCOME10', 'title' => '−10% на первый заказ', 'terms' => 'От 5 000 ₽ · до 31.12'],
    'theme' => OfferExitTheme::from($theme),
];

?>
<div class="ui-showcase__row">
    <?= OfferExit::drawOfferExit(...$args, style: OfferExitStyle::Desktop) ?>
    <?= OfferExit::drawOfferExit(...$args, style: OfferExitStyle::Mobile) ?>
</div>
