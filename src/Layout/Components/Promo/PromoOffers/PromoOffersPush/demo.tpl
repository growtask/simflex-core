<?php

/**
 * Демо PromoOffersPush: default, allowed, blocked; скрипт отключён (auto: false), чтобы показать состояния (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersPush\Layout as PromoOffersPush;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersPush\PromoOffersPushState;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersPush\PromoOffersPushTheme;

$pushTheme = PromoOffersPushTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?php foreach (PromoOffersPushState::cases() as $state): ?>
        <?= PromoOffersPush::drawPromoOffersPush(state: $state, auto: false, theme: $pushTheme) ?>
    <?php endforeach; ?>
</div>
