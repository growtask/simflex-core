<?php

/**
 * Демо OfferSubscribe: default, error, sending, success, desktop и mobile (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferSubscribe\Layout as OfferSubscribe;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSubscribe\OfferSubscribeState;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSubscribe\OfferSubscribeStyle;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSubscribe\OfferSubscribeTheme;

$subscribeTheme = OfferSubscribeTheme::from($theme);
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
    <?= OfferSubscribe::drawOfferSubscribe(...$args, state: OfferSubscribeState::Default, style: OfferSubscribeStyle::Desktop) ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, state: OfferSubscribeState::Error, email: 'name@') ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, state: OfferSubscribeState::Sending, email: 'name@example.com') ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, state: OfferSubscribeState::Success, email: 'name@example.com') ?>
</div>
<p class="ui-showcase__subtitle ui-m">Mobile</p>
<div class="ui-showcase__row">
    <?= OfferSubscribe::drawOfferSubscribe(...$args, style: OfferSubscribeStyle::Mobile) ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, style: OfferSubscribeStyle::Mobile, state: OfferSubscribeState::Error, email: 'name@') ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, style: OfferSubscribeStyle::Mobile, state: OfferSubscribeState::Sending, email: 'name@example.com') ?>
    <?= OfferSubscribe::drawOfferSubscribe(...$args, style: OfferSubscribeStyle::Mobile, state: OfferSubscribeState::Success, email: 'name@example.com') ?>
</div>
