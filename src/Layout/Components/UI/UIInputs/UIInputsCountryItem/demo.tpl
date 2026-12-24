<?php

/**
 * Демо UIInputsCountryItem: страны, выбранная (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCountryItem\Layout as UIInputsCountryItem;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;

?>
<div class="ui-showcase__row">
    <?php foreach (UIInputsPhoneCountry::cases() as $country): ?>
        <?= UIInputsCountryItem::drawUIInputsCountryItem($country, $country === UIInputsPhoneCountry::Ru, $theme) ?>
    <?php endforeach; ?>
</div>
