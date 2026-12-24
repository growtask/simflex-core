<?php

/**
 * Демо Marker: размеры × стили, с иконкой и без (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainStyle;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;

$markerTheme = UIMarkerMainTheme::from($theme);

?>
<?php foreach (UIMarkerMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIMarkerMainStyle::cases() as $style): ?>
            <?= UIMarkerMain::drawUIMarkerMain(
                size: $size,
                style: $style,
                theme: $markerTheme,
                label: $style->name,
            ) ?>
            <?= UIMarkerMain::drawUIMarkerMain(
                icon: 'check',
                size: $size,
                style: $style,
                theme: $markerTheme,
                label: $style->name . ', иконка',
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
