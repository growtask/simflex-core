<?php

namespace Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit;

/**
 * Тип знака преимущества: иконка в маркере или крупное число
 */
enum BaseItemsBenefitType: string
{
    case Icon = 'icon';
    case Number = 'number';
}
