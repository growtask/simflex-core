<?php

namespace Simflex\Core\Layout\Components\UI\UITabs\UITabsImage;

/** Стиль таба с картинкой (Figma Tabs/image): primary — карточка, secondary — без фона до наведения */
enum UITabsImageStyle: string
{
    case Primary = 'primary';
    case Flat = 'flat';
    case Secondary = 'secondary';
    case Outline = 'outline';
}
