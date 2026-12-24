<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall;

enum UIButtonsIconSmallStyle: string
{
    /** Без плашки: крестик закрытия, очистка поля */
    case Flat = 'flat';
    /** Плашка со своей заливкой */
    case Secondary = 'secondary';
}
