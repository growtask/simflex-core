<?php

/**
 * Демо Stepper: размеры × стили × заливка, ширина, ошибка, загрузка, отключённый (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\Layout as Stepper;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainFill;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainSize;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainStyle;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainTheme;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainWidth;

$stepperTheme = UIStepperMainTheme::from($theme);

?>
<?php foreach (UIStepperMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIStepperMainStyle::cases() as $style): ?>
            <?php foreach (UIStepperMainFill::cases() as $fill): ?>
                <?= Stepper::drawUIStepperMain(
                    'ui_stepper_' . $theme . '_' . $size->name . '_' . $style->name . '_' . $fill->name,
                    1,
                    min: 1,
                    max: 5,
                    size: $size,
                    style: $style,
                    fill: $fill,
                    theme: $stepperTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Ширина и состояния</h3>
<div class="ui-showcase__row">
    <?php foreach (UIStepperMainWidth::cases() as $width): ?>
        <?= Stepper::drawUIStepperMain(
            'ui_stepper_width_' . $width->name . '_' . $theme,
            2,
            width: $width,
            theme: $stepperTheme,
        ) ?>
    <?php endforeach; ?>
    <?= Stepper::drawUIStepperMain(
        'ui_stepper_error_' . $theme,
        5,
        max: 5,
        style: UIStepperMainStyle::Input,
        fill: UIStepperMainFill::Outline,
        theme: $stepperTheme,
        error: 'Осталось только 5',
    ) ?>
    <?= Stepper::drawUIStepperMain('ui_stepper_loading_' . $theme, 3, theme: $stepperTheme, loading: true) ?>
    <?= Stepper::drawUIStepperMain('ui_stepper_disabled_' . $theme, 3, theme: $stepperTheme, disabled: true) ?>
</div>
