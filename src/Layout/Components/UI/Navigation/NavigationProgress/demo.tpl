<?php

/**
 * Демо NavigationProgress (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\Navigation\NavigationProgress\Layout as Demo;
use Simflex\Core\Layout\Components\UI\Navigation\NavigationProgress\NavigationProgressTheme;

$theme = NavigationProgressTheme::from($theme);
?>
<h3 class="ui-showcase__subtitle ui-m">0 %</h3>
<?= Demo::drawNavigationProgress(0, fixed: false, track: false, theme: $theme) ?>
<h3 class="ui-showcase__subtitle ui-m">40 %</h3>
<?= Demo::drawNavigationProgress(40, fixed: false, track: false, theme: $theme) ?>
<h3 class="ui-showcase__subtitle ui-m">100 %</h3>
<?= Demo::drawNavigationProgress(100, fixed: false, track: false, theme: $theme) ?>
