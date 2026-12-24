<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgressLabel;

/** Вид полосы с процентами: Progress — идёт, Active — выбрана (рамка бренда), Disabled — недоступна */
enum UILoadersProgressLabelStyle: string
{
    case Progress = 'progress';
    case Active = 'active';
    case Disabled = 'disabled';
}
