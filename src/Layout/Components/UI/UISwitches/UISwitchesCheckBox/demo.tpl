<?php

/**
 * Демо Checkbox: размеры × стили × положение подписи, отмеченный, отключённый, ошибка, согласие
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxPosition;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxStyle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\Layout as Checkbox;

$checkboxTheme = UISwitchesCheckBoxTheme::from($theme);

?>
<?php foreach (UISwitchesCheckBoxSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UISwitchesCheckBoxStyle::cases() as $style): ?>
            <?php foreach (UISwitchesCheckBoxPosition::cases() as $position): ?>
                <?= Checkbox::drawUISwitchesCheckBox(
                    text: $style->name . ', ' . $position->name,
                    style: $style,
                    size: $size,
                    theme: $checkboxTheme,
                    position: $position,
                ) ?>
                <?= Checkbox::drawUISwitchesCheckBox(
                    text: 'checked',
                    style: $style,
                    size: $size,
                    theme: $checkboxTheme,
                    position: $position,
                    attributes: ['checked' => 'checked'],
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Состояния</h3>
<div class="ui-showcase__row">
    <?= Checkbox::drawUISwitchesCheckBox(text: 'disabled', theme: $checkboxTheme, attributes: ['disabled' => 'disabled']) ?>
    <?= Checkbox::drawUISwitchesCheckBox(
        text: 'disabled, checked',
        theme: $checkboxTheme,
        attributes: ['disabled' => 'disabled', 'checked' => 'checked'],
    ) ?>
    <?= Checkbox::drawUISwitchesCheckBox(text: 'Ошибка', theme: $checkboxTheme, error: true) ?>
    <?= Checkbox::drawUISwitchesCheckBox(text: 'Согласие с политикой', theme: $checkboxTheme, policy: true) ?>
</div>
