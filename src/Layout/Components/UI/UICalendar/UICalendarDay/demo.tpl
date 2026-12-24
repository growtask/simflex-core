<?php

/**
 * Демо UICalendarDay: все состояния ячейки дня (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarDay\UICalendarDayState;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarDay\Layout as UICalendarDay;

$calendarTheme = UICalendarMainTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?php foreach (UICalendarDayState::cases() as $state): ?>
        <span title="<?= $state->name ?>"><?= UICalendarDay::drawUICalendarDay(7, $state, $calendarTheme) ?></span>
    <?php endforeach; ?>
</div>
