<?php

/**
 * Демо PromoOffersViewing: метка с согласованием глагола и порогом показа (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersViewing\Layout as PromoOffersViewing;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersViewing\PromoOffersViewingTheme;

$viewingTheme = PromoOffersViewingTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= PromoOffersViewing::drawPromoOffersViewing(count: 12, theme: $viewingTheme) ?>
    <?= PromoOffersViewing::drawPromoOffersViewing(count: 21, theme: $viewingTheme) ?>
    <?= PromoOffersViewing::drawPromoOffersViewing(count: 1, min: 1, theme: $viewingTheme) ?>
</div>
