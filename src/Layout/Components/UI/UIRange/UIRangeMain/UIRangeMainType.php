<?php

namespace Simflex\Core\Layout\Components\UI\UIRange\UIRangeMain;

enum UIRangeMainType: string
{
    /** Две ручки: от и до */
    case Range = 'range';
    /** Одна ручка: значение от минимума */
    case Single = 'single';
}
