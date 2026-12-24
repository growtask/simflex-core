<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain;

/**
 * Что выбирает календарь: дату (виды days, months, years), дату и время (после дня — вид time), только время
 */
enum UICalendarMainMode: string
{
    case Date = 'date';
    case DateTime = 'datetime';
    case Time = 'time';
}
