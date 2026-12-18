<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferCoupon;

/**
 * Состояние карточки промокода (Figma: Promo/Offers/coupon, свойство state): default - код можно скопировать, copied - код скопирован, expired - срок вышел, кнопки копирования нет
 */
enum OfferCouponState: string
{
    case Default = 'default';
    case Copied = 'copied';
    case Expired = 'expired';
}
