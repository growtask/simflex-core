<?php

namespace Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave;

/** Стиль волны (Figma style): проигранная часть main, остальное lighter (primary) или light (accent) */
enum BasePlayerWaveStyle: string
{
    case Primary = 'primary';
    case Accent = 'accent';
}
