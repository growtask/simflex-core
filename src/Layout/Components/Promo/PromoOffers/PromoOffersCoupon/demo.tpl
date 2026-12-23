<?php

/**
 * Демо PromoOffersCoupon: default, copied, expired; нажатие на код копирует его (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\Layout as PromoOffersCoupon;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\PromoOffersCouponState;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\PromoOffersCouponTheme;

$couponTheme = PromoOffersCouponTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= PromoOffersCoupon::drawPromoOffersCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'От 5 000 ₽ · до 31.12', state: PromoOffersCouponState::Default, theme: $couponTheme) ?>
    <?= PromoOffersCoupon::drawPromoOffersCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'От 5 000 ₽ · до 31.12', state: PromoOffersCouponState::Copied, theme: $couponTheme) ?>
    <?= PromoOffersCoupon::drawPromoOffersCoupon(code: 'WELCOME10', title: '−10% на первый заказ', terms: 'Истёк 31.12', state: PromoOffersCouponState::Expired, theme: $couponTheme) ?>
</div>
