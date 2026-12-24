<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress;

/** Determinate — известна доля выполненного (value), Indeterminate — конец неизвестен, полоса бежит */
enum UILoadersProgressType: string
{
    case Determinate = 'determinate';
    case Indeterminate = 'indeterminate';
}
