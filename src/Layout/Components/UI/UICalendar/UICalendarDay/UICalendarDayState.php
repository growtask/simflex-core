<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarDay;

/** Вид ячейки дня (набор Figma Calendar/day) */
enum UICalendarDayState: string
{
    case Default = 'default';
    case Weekend = 'weekend';
    case Muted = 'muted';
    case Today = 'today';
    case Selected = 'selected';
    case RangeStart = 'range-start';
    case InRange = 'in-range';
    case RangeEnd = 'range-end';
    case Disabled = 'disabled';
}
