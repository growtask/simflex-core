<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersExit;

/**
 * Ширина окна для уходящего посетителя (Figma: Promo/Offers/exit, свойство style): desktop - 420, mobile - 302
 */
enum PromoOffersExitStyle: string
{
    case Desktop = 'desktop';
    case Mobile = 'mobile';
}
