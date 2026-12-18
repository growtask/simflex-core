<?php

/**
 * Демо OfferPush: default, allowed, blocked; скрипт отключён (auto: false), чтобы показать состояния (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferPush\Layout as OfferPush;
use Simflex\Core\Layout\Components\Promo\Offers\OfferPush\OfferPushState;
use Simflex\Core\Layout\Components\Promo\Offers\OfferPush\OfferPushTheme;

$pushTheme = OfferPushTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?php foreach (OfferPushState::cases() as $state): ?>
        <?= OfferPush::drawOfferPush(state: $state, auto: false, theme: $pushTheme) ?>
    <?php endforeach; ?>
</div>
