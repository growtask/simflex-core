<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferExit;

/**
 * Ширина окна для уходящего посетителя (Figma: Promo/Offers/exit, свойство style): desktop - 420, mobile - 302
 */
enum OfferExitStyle: string
{
    case Desktop = 'desktop';
    case Mobile = 'mobile';
}
