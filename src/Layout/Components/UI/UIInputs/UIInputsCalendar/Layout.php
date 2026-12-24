<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsCalendar;

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainMode;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\Layout as Calendar;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsDate\Layout as UIInputsDate;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Календарь у поля даты (набор Figma Inputs/calendar): открытый календарь под полем или над ним. В живом поле даты
 * календарь раскрывает скрипт UIInputsMain; здесь он показан постоянно, как образец
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $top Календарь над полем, иначе под ним
     * @param bool $open Показать календарь; false — только поле с кнопкой календаря
     */
    public static function drawUIInputsCalendar(
        bool              $top = false,
        bool              $open = true,
        UIInputsMainTheme $theme = UIInputsMainTheme::Light,
        string            $value = '',
        string            $className = '',
    ): string {
        $field = UIInputsDate::drawUIInputsDate(theme: $theme, value: $value);
        $calendar = $open
            ? Calendar::drawUICalendarMain(
                value: '',
                mode: UICalendarMainMode::Date,
                theme: UICalendarMainTheme::from($theme->value),
            )
            : '';

        return static::draw(compact('field', 'calendar', 'top', 'className'));
    }
}
