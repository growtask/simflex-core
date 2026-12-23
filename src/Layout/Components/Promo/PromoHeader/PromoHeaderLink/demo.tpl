<?php

/**
 * Демо PromoHeaderLink: static, hover, press в обеих темах (витрина Layout\LayoutShowcase)
 * Ссылка белая, поэтому стоит на градиенте
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderLink\PromoHeaderLinkTheme;
use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderLink\Layout as PromoHeaderLink;

$linkTheme = PromoHeaderLinkTheme::from($theme);

?>
<div class="ui-showcase__row" style="background:var(--color-main-gradient1-main);padding:24px;border-radius:var(--radius-ui-medium)">
    <?= PromoHeaderLink::drawPromoHeaderLink(text: 'Static', link: '#', theme: $linkTheme) ?>
    <?= PromoHeaderLink::drawPromoHeaderLink(text: 'Hover', theme: $linkTheme, className: 'header-link_hover') ?>
    <?= PromoHeaderLink::drawPromoHeaderLink(text: 'Press', theme: $linkTheme, className: 'header-link_press') ?>
</div>
