<?php

/**
 * Демо OfferViewing: метка с согласованием глагола и порогом показа (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferViewing\Layout as OfferViewing;
use Simflex\Core\Layout\Components\Promo\Offers\OfferViewing\OfferViewingTheme;

$viewingTheme = OfferViewingTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= OfferViewing::drawOfferViewing(count: 12, theme: $viewingTheme) ?>
    <?= OfferViewing::drawOfferViewing(count: 21, theme: $viewingTheme) ?>
    <?= OfferViewing::drawOfferViewing(count: 1, min: 1, theme: $viewingTheme) ?>
</div>
