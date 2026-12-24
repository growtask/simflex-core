<?php

namespace Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit;

/**
 * Расположение знака: сверху или слева от текста
 */
enum BaseItemsBenefitLayout: string
{
    case Vertical = 'vertical';
    case Horizontal = 'horizontal';
}
