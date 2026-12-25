<?php

namespace Simflex\Core\Layout\Components\Email\EmailMarketing\EmailMarketingMain;

enum EmailMarketingMainType: string
{
    case Subscribe = 'subscribe';
    case Promo = 'promo';
    case Referral = 'referral';
    case WishlistDigest = 'wishlist-digest';
    case NewArrivals = 'new-arrivals';
}
