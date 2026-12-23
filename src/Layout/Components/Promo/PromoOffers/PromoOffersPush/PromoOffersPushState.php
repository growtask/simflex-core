<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersPush;

/**
 * Состояние карточки запроса push (Figma: Promo/Offers/push, свойство state): default - просьба разрешить, allowed - уведомления включены, blocked - заблокированы в браузере
 */
enum PromoOffersPushState: string
{
    case Default = 'default';
    case Allowed = 'allowed';
    case Blocked = 'blocked';
}
