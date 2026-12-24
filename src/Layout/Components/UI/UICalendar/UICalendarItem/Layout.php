<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarItem;

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\Layout as UICalendarMain;
use Simflex\Core\Layout\LayoutBase;

/**
 * Ячейка месяца или года (набор Figma Calendar/item): живёт внутри UICalendarMain (строит script.js); отдельно показывает
 * ячейку в состояниях обычная, текущая, выбранная. Стили — у UICalendarMain (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    public static function drawUICalendarItem(
        string        $text = 'Март',
        bool          $selected = false,
        bool          $current = false,
        UICalendarMainTheme $theme = UICalendarMainTheme::Light,
        string        $className = '',
    ): string {
        UICalendarMain::initAssets();

        return static::draw(compact('text', 'selected', 'current', 'className') + ['theme' => $theme->value]);
    }
}
