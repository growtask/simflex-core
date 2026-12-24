<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarDay;

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\Layout as UICalendarMain;
use Simflex\Core\Layout\LayoutBase;

/**
 * Ячейка дня (набор Figma Calendar/day): живёт внутри UICalendarMain (строит script.js); отдельно показывает
 * ячейку во всех состояниях. Стили — у UICalendarMain (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    public static function drawUICalendarDay(
        int              $day = 1,
        UICalendarDayState $state = UICalendarDayState::Default,
        UICalendarMainTheme    $theme = UICalendarMainTheme::Light,
        string           $className = '',
    ): string {
        UICalendarMain::initAssets();

        return static::draw(compact('day', 'className') + ['state' => $state->value, 'theme' => $theme->value]);
    }
}
