<?php

/**
 * Демо OfferSurvey: default, rated, sent, error, desktop и mobile; звёзды работают (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferSurvey\Layout as OfferSurvey;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSurvey\OfferSurveyState;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSurvey\OfferSurveyStyle;
use Simflex\Core\Layout\Components\Promo\Offers\OfferSurvey\OfferSurveyTheme;

$args = [
    'title' => 'Как прошёл заказ?',
    'text' => 'Оцените доставку и товар, это минута.',
    'theme' => OfferSurveyTheme::from($theme),
];

?>
<p class="ui-showcase__subtitle ui-m">Desktop: default, rated, sent, error</p>
<div class="ui-showcase__row">
    <?= OfferSurvey::drawOfferSurvey(...$args, state: OfferSurveyState::Default, style: OfferSurveyStyle::Desktop) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, state: OfferSurveyState::Rated) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, state: OfferSurveyState::Sent) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, state: OfferSurveyState::Error, comment: 'Text') ?>
</div>
<p class="ui-showcase__subtitle ui-m">Mobile</p>
<div class="ui-showcase__row">
    <?= OfferSurvey::drawOfferSurvey(...$args, style: OfferSurveyStyle::Mobile) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, style: OfferSurveyStyle::Mobile, state: OfferSurveyState::Rated) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, style: OfferSurveyStyle::Mobile, state: OfferSurveyState::Sent) ?>
    <?= OfferSurvey::drawOfferSurvey(...$args, style: OfferSurveyStyle::Mobile, state: OfferSurveyState::Error, comment: 'Text') ?>
</div>
