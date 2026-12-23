<?php

/**
 * Демо PromoOffersSubscribe: default, error, sending, success, desktop и mobile (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSubscribe\Layout as PromoOffersSubscribe;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSubscribe\PromoOffersSubscribeState;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSubscribe\PromoOffersSubscribeStyle;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSubscribe\PromoOffersSubscribeTheme;

$subscribeTheme = PromoOffersSubscribeTheme::from($theme);
$coupon = ['code' => 'WELCOME10', 'title' => '−10% на первый заказ', 'terms' => 'От 5 000 ₽ · до 31.12'];
$args = [
    'title' => '−10% на первый заказ',
    'text' => 'Подпишитесь на новости и получите промокод на первый заказ.',
    'coupon' => $coupon,
    'theme' => $subscribeTheme,
];

?>
<p class="ui-showcase__subtitle ui-m">Desktop: default, error, sending, success</p>
<div class="ui-showcase__row">
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, state: PromoOffersSubscribeState::Default, style: PromoOffersSubscribeStyle::Desktop) ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, state: PromoOffersSubscribeState::Error, email: 'name@') ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, state: PromoOffersSubscribeState::Sending, email: 'name@example.com') ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, state: PromoOffersSubscribeState::Success, email: 'name@example.com') ?>
</div>
<p class="ui-showcase__subtitle ui-m">Mobile</p>
<div class="ui-showcase__row">
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, style: PromoOffersSubscribeStyle::Mobile) ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, style: PromoOffersSubscribeStyle::Mobile, state: PromoOffersSubscribeState::Error, email: 'name@') ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, style: PromoOffersSubscribeStyle::Mobile, state: PromoOffersSubscribeState::Sending, email: 'name@example.com') ?>
    <?= PromoOffersSubscribe::drawPromoOffersSubscribe(...$args, style: PromoOffersSubscribeStyle::Mobile, state: PromoOffersSubscribeState::Success, email: 'name@example.com') ?>
</div>
