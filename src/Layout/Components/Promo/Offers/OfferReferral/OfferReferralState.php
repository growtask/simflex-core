<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferReferral;

/**
 * Состояние реферальной карточки (Figma: Promo/Offers/referral, свойство state): default - ссылка, copied - ссылка скопирована
 */
enum OfferReferralState: string
{
    case Default = 'default';
    case Copied = 'copied';
}
