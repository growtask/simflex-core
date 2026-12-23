<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon;

/**
 * Состояние карточки промокода (Figma: Promo/Offers/coupon, свойство state): default - код можно скопировать, copied - код скопирован, expired - срок вышел, кнопки копирования нет
 */
enum PromoOffersCouponState: string
{
    case Default = 'default';
    case Copied = 'copied';
    case Expired = 'expired';
}
