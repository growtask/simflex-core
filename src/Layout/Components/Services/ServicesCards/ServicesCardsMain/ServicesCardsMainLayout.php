<?php

namespace Simflex\Core\Layout\Components\Services\ServicesCards\ServicesCardsMain;

/** Раскладка (Figma layout): Card — для сетки, List — для длинного списка (картинка слева, всё в строку) */
enum ServicesCardsMainLayout: string
{
    case Card = 'card';
    case List = 'list';
}
