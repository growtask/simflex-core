<?php

/**
 * Демо UINavigationProgress (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationProgress\Layout as Demo;
use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationProgress\UINavigationProgressTheme;

$theme = UINavigationProgressTheme::from($theme);
?>
<h3 class="ui-showcase__subtitle ui-m">0 %</h3>
<?= Demo::drawUINavigationProgress(0, fixed: false, track: false, theme: $theme) ?>
<h3 class="ui-showcase__subtitle ui-m">40 %</h3>
<?= Demo::drawUINavigationProgress(40, fixed: false, track: false, theme: $theme) ?>
<h3 class="ui-showcase__subtitle ui-m">100 %</h3>
<?= Demo::drawUINavigationProgress(100, fixed: false, track: false, theme: $theme) ?>
