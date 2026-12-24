<?php

namespace Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderMain;

/** Ширина карточек (Figma step): m — крупные, s — мелкие (больше в ряд) */
enum BaseSliderMainStep: string
{
    case Medium = 'm';
    case Small = 's';
}
