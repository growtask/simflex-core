<?php

/**
 * Демо UICalendarItem: ячейка месяца и года в трёх состояниях (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarItem\Layout as UICalendarItem;

$calendarTheme = UICalendarMainTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= UICalendarItem::drawUICalendarItem('Март', theme: $calendarTheme) ?>
    <?= UICalendarItem::drawUICalendarItem('Апрель', current: true, theme: $calendarTheme) ?>
    <?= UICalendarItem::drawUICalendarItem('Май', selected: true, theme: $calendarTheme) ?>
    <?= UICalendarItem::drawUICalendarItem('2026', theme: $calendarTheme) ?>
</div>
