<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferPush;

/**
 * Состояние карточки запроса push (Figma: Promo/Offers/push, свойство state): default - просьба разрешить, allowed - уведомления включены, blocked - заблокированы в браузере
 */
enum OfferPushState: string
{
    case Default = 'default';
    case Allowed = 'allowed';
    case Blocked = 'blocked';
}
