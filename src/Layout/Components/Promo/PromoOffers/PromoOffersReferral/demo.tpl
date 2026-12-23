<?php

/**
 * Демо PromoOffersReferral: default, copied, desktop и mobile; ссылка копируется (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral\Layout as PromoOffersReferral;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral\PromoOffersReferralState;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral\PromoOffersReferralStyle;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral\PromoOffersReferralTheme;

$args = [
    'title' => 'Пригласите друга и получите 500 баллов',
    'text' => 'Друг получит 500 баллов за первый заказ, и вы столько же.',
    'link' => 'simflex.shop/r/anna24',
    'stats' => [['value' => 3, 'label' => 'друзей приглашено'], ['value' => 1500, 'label' => 'баллов получено']],
    'theme' => PromoOffersReferralTheme::from($theme),
];

?>
<div class="ui-showcase__row">
    <?= PromoOffersReferral::drawPromoOffersReferral(...$args, state: PromoOffersReferralState::Default, style: PromoOffersReferralStyle::Desktop) ?>
    <?= PromoOffersReferral::drawPromoOffersReferral(...$args, state: PromoOffersReferralState::Copied) ?>
</div>
<div class="ui-showcase__row">
    <?= PromoOffersReferral::drawPromoOffersReferral(...$args, style: PromoOffersReferralStyle::Mobile) ?>
    <?= PromoOffersReferral::drawPromoOffersReferral(...$args, style: PromoOffersReferralStyle::Mobile, state: PromoOffersReferralState::Copied) ?>
</div>
