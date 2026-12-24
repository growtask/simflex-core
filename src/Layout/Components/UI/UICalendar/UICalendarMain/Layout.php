<?php

namespace Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\LayoutBase;

/**
 * Календарь (Figma Calendar/calendar, day, item; design-ui-calendar.md): виды days (сетка дней, неделя
 * с понедельника), months, years, time (часы и минуты). Сетку строит script.js по data-value; выбор — событие
 * calendar:select на корне ({detail: {value: 'Y-m-d' | 'Y-m-d H:i' | 'H:i'}}). Поле даты — TextInput с
 * UIInputsMainKind::Date, DateTime, Time: календарь раскрывается под ним
 */
class Layout extends LayoutBase
{
    private static int $counter = 0;

    /**
     * @param string $value Выбранное значение в ISO: 'Y-m-d', 'Y-m-d H:i' или 'H:i'; пусто — не выбрано
     * @param bool $card Карточка: фон, тень, радиус (у всплывающего календаря); без неё — только отступы
     * @param string $min Самая ранняя дата 'Y-m-d' (раньше — недоступны), пусто — без ограничения
     * @param string $max Самая поздняя дата 'Y-m-d', пусто — без ограничения
     * @param int $minuteStep Шаг минут в виде time
     * @param string $label Доступное имя календаря
     * @param array<string,string> $attributes Атрибуты корня
     * @param UICalendarMainSelection $selection None — только показ, Single — один день, Range — диапазон
     *        (значение 'Y-m-d/Y-m-d', событие calendar:select после выбора конца)
     * @param UICalendarMainFormat $format H24 или H12 (в виде time колонки часов, минут и AM/PM)
     */
    public static function drawUICalendarMain(
        string        $value = '',
        UICalendarMainMode  $mode = UICalendarMainMode::Date,
        UICalendarMainTheme $theme = UICalendarMainTheme::Light,
        bool          $card = true,
        string        $min = '',
        string        $max = '',
        int           $minuteStep = 5,
        string        $label = 'Календарь',
        string        $id = '',
        string        $className = '',
        array         $attributes = [],
        UICalendarMainSelection $selection = UICalendarMainSelection::Single,
        UICalendarMainFormat $format = UICalendarMainFormat::H24,
    ): string {
        $id = $id !== '' ? $id : 'sf-calendar-' . ++self::$counter;
        $arrow = fn(string $icon, string $text, string $step) => ButtonIcon::drawUIButtonsIconSmall(
            icon: $icon,
            label: $text,
            className: 'calendar__arrow',
            style: UIButtonsIconSmallStyle::Flat,
            theme: UIButtonsIconSmallTheme::from($theme->value),
            attributes: ['data-sf-calendar-step' => $step],
        );
        $prev = $arrow('chevron-m-left', 'Назад', '-1');
        $next = $arrow('chevron-m-right', 'Вперёд', '1');

        return static::draw(compact(
            'value',
            'card',
            'min',
            'max',
            'minuteStep',
            'label',
            'id',
            'className',
            'attributes',
            'prev',
            'next'
        ) + [
            'mode' => $mode->value,
            'theme' => $theme->value,
            'selection' => $selection->value,
            'format' => $format->value,
        ]);
    }
}
