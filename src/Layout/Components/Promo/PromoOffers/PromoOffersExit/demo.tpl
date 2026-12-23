<?php

/**
 * Демо PromoOffersExit: desktop и mobile (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersExit\Layout as PromoOffersExit;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersExit\PromoOffersExitStyle;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersExit\PromoOffersExitTheme;

$args = [
    'title' => 'Постойте! Скидка 10%',
    'text' => 'Промокод на первый заказ действует 24 часа.',
    'coupon' => ['code' => 'WELCOME10', 'title' => '−10% на первый заказ', 'terms' => 'От 5 000 ₽ · до 31.12'],
    'theme' => PromoOffersExitTheme::from($theme),
];

?>
<div class="ui-showcase__row">
    <?= PromoOffersExit::drawPromoOffersExit(...$args, style: PromoOffersExitStyle::Desktop) ?>
    <?= PromoOffersExit::drawPromoOffersExit(...$args, style: PromoOffersExitStyle::Mobile) ?>
</div>
