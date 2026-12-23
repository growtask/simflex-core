<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral;

/**
 * Состояние реферальной карточки (Figma: Promo/Offers/referral, свойство state): default - ссылка, copied - ссылка скопирована
 */
enum PromoOffersReferralState: string
{
    case Default = 'default';
    case Copied = 'copied';
}
