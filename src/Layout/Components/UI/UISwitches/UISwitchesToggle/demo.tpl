<?php

/**
 * Демо ToggleSwitch: размеры × положение подписи, с иконкой и без, включённый, отключённый
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\Layout as Toggle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesTogglePosition;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesToggleSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesToggleTheme;

$toggleTheme = UISwitchesToggleTheme::from($theme);

?>
<?php foreach (UISwitchesToggleSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UISwitchesTogglePosition::cases() as $position): ?>
            <?= Toggle::drawUISwitchesToggle(
                text: $position->name,
                size: $size,
                theme: $toggleTheme,
                position: $position,
            ) ?>
            <?= Toggle::drawUISwitchesToggle(
                text: 'checked',
                size: $size,
                theme: $toggleTheme,
                position: $position,
                attributes: ['checked' => 'checked'],
            ) ?>
            <?= Toggle::drawUISwitchesToggle(
                text: 'без иконки',
                icon: false,
                size: $size,
                theme: $toggleTheme,
                position: $position,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Состояния</h3>
<div class="ui-showcase__row">
    <?= Toggle::drawUISwitchesToggle(text: 'disabled', theme: $toggleTheme, attributes: ['disabled' => 'disabled']) ?>
    <?= Toggle::drawUISwitchesToggle(
        text: 'disabled, checked',
        theme: $toggleTheme,
        attributes: ['disabled' => 'disabled', 'checked' => 'checked'],
    ) ?>
</div>
