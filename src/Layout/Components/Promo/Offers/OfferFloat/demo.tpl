<?php

/**
 * Демо OfferFloat: все три кнопки, чат со звонком и один «наверх»; в потоке страницы (inline) вместо угла экрана (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferFloat\Layout as OfferFloat;
use Simflex\Core\Layout\Components\Promo\Offers\OfferFloat\OfferFloatTheme;

$floatTheme = OfferFloatTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= OfferFloat::drawOfferFloat(chatLink: '#', callLink: 'tel:+78005553535', theme: $floatTheme, inline: true) ?>
    <?= OfferFloat::drawOfferFloat(chatLink: '#', callLink: 'tel:+78005553535', top: false, theme: $floatTheme, inline: true) ?>
    <?= OfferFloat::drawOfferFloat(chat: false, call: false, theme: $floatTheme, inline: true) ?>
</div>
