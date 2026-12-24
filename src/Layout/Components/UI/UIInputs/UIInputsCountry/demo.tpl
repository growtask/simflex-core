<?php

/**
 * Демо UIInputsCountry: кнопка страны, с открытым списком, недоступная (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCountry\Layout as UIInputsCountry;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;

?>
<div class="ui-showcase__row">
    <?= UIInputsCountry::drawUIInputsCountry(UIInputsPhoneCountry::Ru, theme: $theme) ?>
    <?= UIInputsCountry::drawUIInputsCountry(UIInputsPhoneCountry::Kz, theme: $theme) ?>
    <?= UIInputsCountry::drawUIInputsCountry(UIInputsPhoneCountry::Ru, open: true, theme: $theme) ?>
    <?= UIInputsCountry::drawUIInputsCountry(UIInputsPhoneCountry::Ru, disabled: true, theme: $theme) ?>
</div>
