<?php

/**
 * Демо RadioColor: размеры × 10 цветов, выбранный, отключённый (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadioColor\Layout as RadioColor;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadioColor\UISwitchesRadioColorSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadioColor\UISwitchesRadioColorTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadioColor\UISwitchesRadioColorValue;

$colorTheme = UISwitchesRadioColorTheme::from($theme);

?>
<?php foreach (UISwitchesRadioColorSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UISwitchesRadioColorValue::cases() as $color): ?>
            <?= RadioColor::drawUISwitchesRadioColor(
                name: 'ui_color_' . $size->value . '_' . $theme,
                value: $color->value,
                label: $color->name,
                color: $color,
                checked: $color === UISwitchesRadioColorValue::Blue,
                size: $size,
                theme: $colorTheme,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Отключённый</h3>
<div class="ui-showcase__row">
    <?= RadioColor::drawUISwitchesRadioColor(
        name: 'ui_color_disabled_' . $theme,
        value: 'red',
        label: 'Red',
        color: UISwitchesRadioColorValue::Red,
        disabled: true,
        theme: $colorTheme,
    ) ?>
</div>
