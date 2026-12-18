<?php

/**
 * Демо HeaderLink: static, hover, press в обеих темах (витрина Layout\LayoutShowcase)
 * Ссылка белая, поэтому стоит на градиенте
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Header\HeaderLink\HeaderLinkTheme;
use Simflex\Core\Layout\Components\Promo\Header\HeaderLink\Layout as HeaderLink;

$linkTheme = HeaderLinkTheme::from($theme);

?>
<div class="ui-showcase__row" style="background:var(--color-main-gradient1-main);padding:24px;border-radius:var(--radius-ui-medium)">
    <?= HeaderLink::drawHeaderLink(text: 'Static', link: '#', theme: $linkTheme) ?>
    <?= HeaderLink::drawHeaderLink(text: 'Hover', theme: $linkTheme, className: 'header-link_hover') ?>
    <?= HeaderLink::drawHeaderLink(text: 'Press', theme: $linkTheme, className: 'header-link_press') ?>
</div>
