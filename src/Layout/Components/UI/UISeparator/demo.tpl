<?php

/**
 * Демо Separator: горизонтальный и вертикальный (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UISeparator\UISeparatorOrientation;
use Simflex\Core\Layout\Components\UI\UISeparator\UISeparatorTheme;

$separatorTheme = UISeparatorTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m"><?= UISeparatorOrientation::Horizontal->name ?></h3>
<p>Текст до разделителя</p>
<?= UISeparator::drawUISeparator(orientation: UISeparatorOrientation::Horizontal, theme: $separatorTheme) ?>
<p>Текст после разделителя</p>

<h3 class="ui-showcase__subtitle ui-m"><?= UISeparatorOrientation::Vertical->name ?></h3>
<div class="ui-showcase__row">
    <span>Слева</span>
    <?= UISeparator::drawUISeparator(orientation: UISeparatorOrientation::Vertical, theme: $separatorTheme) ?>
    <span>Справа</span>
</div>
