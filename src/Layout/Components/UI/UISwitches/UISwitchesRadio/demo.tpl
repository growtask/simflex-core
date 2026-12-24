<?php

/**
 * Демо RadioOption: размеры × положение подписи, выбранный, отключённый (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\Layout as Radio;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\UISwitchesRadioPosition;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\UISwitchesRadioSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\UISwitchesRadioTheme;

$radioTheme = UISwitchesRadioTheme::from($theme);

?>
<?php foreach (UISwitchesRadioSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UISwitchesRadioPosition::cases() as $position): ?>
            <?php $id = 'ui-radio-' . $theme . '-' . $size->name . '-' . $position->name; ?>
            <?= Radio::drawUISwitchesRadio(
                text: $position->name,
                id: $id,
                size: $size,
                theme: $radioTheme,
                position: $position,
            ) ?>
            <?= Radio::drawUISwitchesRadio(
                text: 'checked',
                id: $id . '-checked',
                size: $size,
                theme: $radioTheme,
                position: $position,
                attributes: ['checked' => 'checked'],
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Состояния</h3>
<div class="ui-showcase__row">
    <?= Radio::drawUISwitchesRadio(
        text: 'disabled',
        id: 'ui-radio-disabled-' . $theme,
        theme: $radioTheme,
        attributes: ['disabled' => 'disabled'],
    ) ?>
    <?= Radio::drawUISwitchesRadio(
        text: 'disabled, checked',
        id: 'ui-radio-disabled-checked-' . $theme,
        theme: $radioTheme,
        attributes: ['disabled' => 'disabled', 'checked' => 'checked'],
    ) ?>
</div>
