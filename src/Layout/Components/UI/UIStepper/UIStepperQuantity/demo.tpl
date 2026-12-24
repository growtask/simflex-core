<?php

/**
 * Демо UIStepperQuantity: размер × заливка, предел остатка, недоступный (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainFill;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainSize;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainTheme;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperQuantity\Layout as UIStepperQuantity;

$stepperTheme = UIStepperMainTheme::from($theme);

?>
<?php foreach (UIStepperMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIStepperMainFill::cases() as $fill): ?>
            <?= UIStepperQuantity::drawUIStepperQuantity(value: 1, fill: $fill, size: $size, theme: $stepperTheme) ?>
            <?= UIStepperQuantity::drawUIStepperQuantity(value: 5, stock: 5, fill: $fill, size: $size, theme: $stepperTheme) ?>
        <?php endforeach; ?>
        <?= UIStepperQuantity::drawUIStepperQuantity(value: 2, size: $size, theme: $stepperTheme, disabled: true) ?>
    </div>
<?php endforeach; ?>
