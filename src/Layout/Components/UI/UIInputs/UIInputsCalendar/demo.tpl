<?php

/**
 * Демо UIInputsCalendar: календарь под полем, над полем и закрытый (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCalendar\Layout as UIInputsCalendar;

$inputTheme = UIInputsMainTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= UIInputsCalendar::drawUIInputsCalendar(theme: $inputTheme) ?>
    <?= UIInputsCalendar::drawUIInputsCalendar(top: true, theme: $inputTheme) ?>
    <?= UIInputsCalendar::drawUIInputsCalendar(open: false, theme: $inputTheme) ?>
</div>
