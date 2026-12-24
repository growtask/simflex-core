<?php

/**
 * Демо UITabsMarker: размеры × стили, активный, отключённый, без описания и бейджа, свой слот (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMarker\Layout as UITabsMarker;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMarker\UITabsMarkerSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMarker\UITabsMarkerStyle;

$tabTheme = UITabsMainTheme::from($theme);

?>
<?php foreach (UITabsMarkerSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <?php foreach (UITabsMarkerStyle::cases() as $style): ?>
        <div class="ui-showcase__row">
            <?= UITabsMarker::drawUITabsMarker(
                text: $style->name,
                description: 'Description',
                icon: 'check',
                badge: '3',
                iconRight: 'chevron-m-down',
                style: $style,
                size: $size,
                theme: $tabTheme,
            ) ?>
            <?= UITabsMarker::drawUITabsMarker(
                text: 'active',
                description: 'Description',
                icon: 'check',
                iconRight: 'chevron-m-down',
                style: $style,
                size: $size,
                theme: $tabTheme,
                active: true,
            ) ?>
            <?= UITabsMarker::drawUITabsMarker(
                text: 'disabled',
                description: 'Description',
                icon: 'check',
                style: $style,
                size: $size,
                theme: $tabTheme,
                disabled: true,
            ) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Без описания, без слота, свой слот</h3>
<div class="ui-showcase__row">
    <?= UITabsMarker::drawUITabsMarker(text: 'Без описания', icon: 'check', theme: $tabTheme) ?>
    <?= UITabsMarker::drawUITabsMarker(text: 'Без слота', description: 'Description', iconRight: 'chevron-m-down', theme: $tabTheme) ?>
    <?= UITabsMarker::drawUITabsMarker(
        text: 'Свой слот',
        description: 'Любой HTML слева',
        slot: '<strong>Pro</strong>',
        link: '#tab-marker',
        theme: $tabTheme,
    ) ?>
</div>
