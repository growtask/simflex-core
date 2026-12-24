<?php

namespace Simflex\Core\Layout\Components\UI\UIRange\UIRangeMain;

enum UIRangeMainWidth: string
{
    /** Фиксированная ширина 220 px */
    case Hug = 'hug';
    /** На всю ширину контейнера */
    case Fill = 'fill';
}
