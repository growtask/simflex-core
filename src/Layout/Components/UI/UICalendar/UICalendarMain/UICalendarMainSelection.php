<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain;

/**
 * Как выбираются дни: None — календарь только показывает даты, Single — один день, Range — диапазон двумя кликами
 */
enum UICalendarMainSelection: string
{
    case None = 'none';
    case Single = 'single';
    case Range = 'range';
}
