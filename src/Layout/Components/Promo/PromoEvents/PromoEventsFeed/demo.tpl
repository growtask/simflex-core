<?php

/**
 * Демо PromoEventsFeed: default со списком и error (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoEvents\PromoEventsFeed\Layout as PromoEventsFeed;
use Simflex\Core\Layout\Components\Promo\PromoEvents\PromoEventsFeed\PromoEventsFeedState;
use Simflex\Core\Layout\Components\Promo\PromoEvents\PromoEventsFeed\PromoEventsFeedTheme;

$feedTheme = PromoEventsFeedTheme::from($theme);
$list = '<p class="ui-m">Здесь список карточек событий (PromoFixedEvent), заголовок, фильтры и «Загрузить ещё».</p>';

?>
<p class="ui-showcase__subtitle ui-m">Error</p>
<?= PromoEventsFeed::drawPromoEventsFeed(content: $list, state: PromoEventsFeedState::Error, theme: $feedTheme) ?>
<p class="ui-showcase__subtitle ui-m">Default</p>
<?= PromoEventsFeed::drawPromoEventsFeed(content: $list, state: PromoEventsFeedState::Default, theme: $feedTheme) ?>
