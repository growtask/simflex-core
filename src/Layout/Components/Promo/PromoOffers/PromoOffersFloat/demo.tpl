<?php

/**
 * Демо PromoOffersFloat: все три кнопки, чат со звонком и один «наверх»; в потоке страницы (inline) вместо угла экрана (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersFloat\Layout as PromoOffersFloat;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersFloat\PromoOffersFloatTheme;

$floatTheme = PromoOffersFloatTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= PromoOffersFloat::drawPromoOffersFloat(chatLink: '#', callLink: 'tel:+78005553535', theme: $floatTheme, inline: true) ?>
    <?= PromoOffersFloat::drawPromoOffersFloat(chatLink: '#', callLink: 'tel:+78005553535', top: false, theme: $floatTheme, inline: true) ?>
    <?= PromoOffersFloat::drawPromoOffersFloat(chat: false, call: false, theme: $floatTheme, inline: true) ?>
</div>
