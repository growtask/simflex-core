<?php

/**
 * Демо PromoOffersSurvey: default, rated, sent, error, desktop и mobile; звёзды работают (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey\Layout as PromoOffersSurvey;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey\PromoOffersSurveyState;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey\PromoOffersSurveyStyle;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey\PromoOffersSurveyTheme;

$args = [
    'title' => 'Как прошёл заказ?',
    'text' => 'Оцените доставку и товар, это минута.',
    'theme' => PromoOffersSurveyTheme::from($theme),
];

?>
<p class="ui-showcase__subtitle ui-m">Desktop: default, rated, sent, error</p>
<div class="ui-showcase__row">
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, state: PromoOffersSurveyState::Default, style: PromoOffersSurveyStyle::Desktop) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, state: PromoOffersSurveyState::Rated) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, state: PromoOffersSurveyState::Sent) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, state: PromoOffersSurveyState::Error, comment: 'Text') ?>
</div>
<p class="ui-showcase__subtitle ui-m">Mobile</p>
<div class="ui-showcase__row">
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, style: PromoOffersSurveyStyle::Mobile) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, style: PromoOffersSurveyStyle::Mobile, state: PromoOffersSurveyState::Rated) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, style: PromoOffersSurveyStyle::Mobile, state: PromoOffersSurveyState::Sent) ?>
    <?= PromoOffersSurvey::drawPromoOffersSurvey(...$args, style: PromoOffersSurveyStyle::Mobile, state: PromoOffersSurveyState::Error, comment: 'Text') ?>
</div>
