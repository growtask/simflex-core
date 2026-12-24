<?php

/**
 * Демо UITabsHeading: размеры × стили, активный, отключённый, со счётчиком (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsHeading\Layout as UITabsHeading;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsHeading\UITabsHeadingSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsHeading\UITabsHeadingStyle;

$tabTheme = UITabsMainTheme::from($theme);

?>
<?php foreach (UITabsHeadingSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UITabsHeadingStyle::cases() as $style): ?>
            <?= UITabsHeading::drawUITabsHeading(text: $style->name, badge: '12', style: $style, size: $size, theme: $tabTheme) ?>
            <?= UITabsHeading::drawUITabsHeading(text: 'active', badge: '12', style: $style, size: $size, theme: $tabTheme, active: true) ?>
            <?= UITabsHeading::drawUITabsHeading(text: 'no badge', style: $style, size: $size, theme: $tabTheme) ?>
            <?= UITabsHeading::drawUITabsHeading(text: 'disabled', style: $style, size: $size, theme: $tabTheme, disabled: true) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
