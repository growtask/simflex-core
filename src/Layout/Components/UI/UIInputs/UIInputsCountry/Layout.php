<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCountry;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\Layout as PhoneInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;
use Simflex\Core\Layout\LayoutBase;

/**
 * Кнопка страны поля телефона (набор Figma Inputs/country): флаг и стрелка, открывает список стран. В живом поле её
 * включает UIInputsPhone; здесь кнопка показана отдельно, с открытым списком или без. Стили общие с UIInputsPhone
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $open Показать список стран под кнопкой
     */
    public static function drawUIInputsCountry(
        UIInputsPhoneCountry $country = UIInputsPhoneCountry::Ru,
        bool         $open = false,
        bool         $disabled = false,
        string       $theme = 'light',
        string       $className = '',
    ): string {
        PhoneInput::initAssets();

        return static::draw(compact('country', 'open', 'disabled', 'theme', 'className'));
    }
}
