<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCountryItem;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\Layout as PhoneInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;
use Simflex\Core\Layout\LayoutBase;

/**
 * Строка списка стран (набор Figma Inputs/country-item): флаг, название и телефонный код. Живёт в списке UIInputsCountry;
 * стили общие с UIInputsPhone
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $active Страна выбрана
     */
    public static function drawUIInputsCountryItem(
        UIInputsPhoneCountry $country = UIInputsPhoneCountry::Ru,
        bool         $active = false,
        string       $theme = 'light',
        string       $className = '',
    ): string {
        PhoneInput::initAssets();

        return static::draw(compact('country', 'active', 'theme', 'className'));
    }
}
