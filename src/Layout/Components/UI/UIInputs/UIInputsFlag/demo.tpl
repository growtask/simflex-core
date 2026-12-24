<?php

/**
 * Демо UIInputsFlag: все флаги (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsFlag\Layout as UIInputsFlag;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;

?>
<div class="ui-showcase__row">
    <?php foreach (UIInputsPhoneCountry::cases() as $country): ?>
        <?= UIInputsFlag::drawUIInputsFlag($country) ?>
    <?php endforeach; ?>
</div>
