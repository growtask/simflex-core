<?php

/**
 * Демо UIInputsEye: обычная, нажатая и недоступная (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsEye\Layout as UIInputsEye;

$eyeTheme = UIButtonsIconSmallTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= UIInputsEye::drawUIInputsEye(theme: $eyeTheme) ?>
    <?= UIInputsEye::drawUIInputsEye(active: true, theme: $eyeTheme) ?>
    <?= UIInputsEye::drawUIInputsEye(disabled: true, theme: $eyeTheme) ?>
</div>
