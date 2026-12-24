<?php

namespace Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderMain;

/** Управление рядом (Figma type): стрелки, индикатор шагов или ничего */
enum BaseSliderMainType: string
{
    case Arrows = 'arrows';
    case Steps = 'steps';
    case None = 'none';
}
