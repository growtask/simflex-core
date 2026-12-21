<?php

/**
 * Демо EventFeed: default со списком и error (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Events\EventFeed\Layout as EventFeed;
use Simflex\Core\Layout\Components\Promo\Events\EventFeed\EventFeedState;
use Simflex\Core\Layout\Components\Promo\Events\EventFeed\EventFeedTheme;

$feedTheme = EventFeedTheme::from($theme);
$list = '<p class="ui-m">Здесь список карточек событий (FixedEvent), заголовок, фильтры и «Загрузить ещё».</p>';

?>
<p class="ui-showcase__subtitle ui-m">Error</p>
<?= EventFeed::drawEventFeed(content: $list, state: EventFeedState::Error, theme: $feedTheme) ?>
<p class="ui-showcase__subtitle ui-m">Default</p>
<?= EventFeed::drawEventFeed(content: $list, state: EventFeedState::Default, theme: $feedTheme) ?>
