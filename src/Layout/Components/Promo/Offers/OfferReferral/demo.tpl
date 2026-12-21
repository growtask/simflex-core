<?php

/**
 * Демо OfferReferral: default, copied, desktop и mobile; ссылка копируется (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferReferral\Layout as OfferReferral;
use Simflex\Core\Layout\Components\Promo\Offers\OfferReferral\OfferReferralState;
use Simflex\Core\Layout\Components\Promo\Offers\OfferReferral\OfferReferralStyle;
use Simflex\Core\Layout\Components\Promo\Offers\OfferReferral\OfferReferralTheme;

$args = [
    'title' => 'Пригласите друга и получите 500 баллов',
    'text' => 'Друг получит 500 баллов за первый заказ, и вы столько же.',
    'link' => 'simflex.shop/r/anna24',
    'stats' => [['value' => 3, 'label' => 'друзей приглашено'], ['value' => 1500, 'label' => 'баллов получено']],
    'theme' => OfferReferralTheme::from($theme),
];

?>
<div class="ui-showcase__row">
    <?= OfferReferral::drawOfferReferral(...$args, state: OfferReferralState::Default, style: OfferReferralStyle::Desktop) ?>
    <?= OfferReferral::drawOfferReferral(...$args, state: OfferReferralState::Copied) ?>
</div>
<div class="ui-showcase__row">
    <?= OfferReferral::drawOfferReferral(...$args, style: OfferReferralStyle::Mobile) ?>
    <?= OfferReferral::drawOfferReferral(...$args, style: OfferReferralStyle::Mobile, state: OfferReferralState::Copied) ?>
</div>
