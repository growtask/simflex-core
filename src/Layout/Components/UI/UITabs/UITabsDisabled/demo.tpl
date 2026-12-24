<?php

/**
 * Демо UITabsDisabled: стиль × размер, с иконками и бейджем (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsDisabled\Layout as UITabsDisabled;

$tabTheme = UITabsMainTheme::from($theme);

?>
<?php foreach (UITabsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UITabsMainStyle::cases() as $style): ?>
            <?= UITabsDisabled::drawUITabsDisabled('Раздел', style: $style, size: $size, theme: $tabTheme) ?>
            <?= UITabsDisabled::drawUITabsDisabled('С иконкой', iconLeft: 'plus', badge: '3', style: $style, size: $size, theme: $tabTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
