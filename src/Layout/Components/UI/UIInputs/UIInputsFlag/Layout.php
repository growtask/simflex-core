<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsFlag;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\Layout as PhoneInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;
use Simflex\Core\Layout\LayoutBase;

/**
 * Флаг страны (набор Figma Inputs/flag): ru, by, am, ge, kz, uz. Упрощённые рисунки; темы нет. Стили общие с UIInputsPhone
 */
class Layout extends LayoutBase
{
    public static function drawUIInputsFlag(UIInputsPhoneCountry $style = UIInputsPhoneCountry::Ru, string $className = ''): string
    {
        PhoneInput::initAssets();

        return static::draw(compact('className') + ['style' => $style->value]);
    }
}
