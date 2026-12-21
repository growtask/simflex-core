<?php

/**
 * Демо OfferCoupon: default, copied, expired; нажатие на код копирует его (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferCoupon\Layout as OfferCoupon;
use Simflex\Core\Layout\Components\Promo\Offers\OfferCoupon\OfferCouponState;
use Simflex\Core\Layout\Components\Promo\Offers\OfferCoupon\OfferCouponTheme;

$couponTheme = OfferCouponTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= OfferCoupon::drawOfferCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'От 5 000 ₽ · до 31.12', state: OfferCouponState::Default, theme: $couponTheme) ?>
    <?= OfferCoupon::drawOfferCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'От 5 000 ₽ · до 31.12', state: OfferCouponState::Copied, theme: $couponTheme) ?>
    <?= OfferCoupon::drawOfferCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'Истёк 31.12', state: OfferCouponState::Expired, theme: $couponTheme) ?>
</div>
