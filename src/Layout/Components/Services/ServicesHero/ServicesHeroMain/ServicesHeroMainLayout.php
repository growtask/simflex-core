<?php

namespace Simflex\Core\Layout\Components\Services\ServicesHero\ServicesHeroMain;

/** Раскладка (Figma layout): картинка справа или слева, без картинки по центру, картинка фоном */
enum ServicesHeroMainLayout: string
{
    case Right = 'right';
    case Left = 'left';
    case Center = 'center';
    case Cover = 'cover';
}
