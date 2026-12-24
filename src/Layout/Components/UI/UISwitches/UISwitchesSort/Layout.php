<?php

namespace Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSort;

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\Layout as SortButton;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonStyle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Переключатель направления сортировки (набор Figma Switches/sort): название и две кнопки UISwitchesSortButton друг над другом. Атрибут aria-sort ставится на th таблицы: значение — UISwitchesSortDirection::value
 */
class Layout extends LayoutBase
{
    /**
     * Заголовок столбца с сортировкой: название и кнопки «по возрастанию» и «по убыванию»
     * @param string $text Название столбца (экранируется)
     * @param string $linkAscending Адрес сортировки по возрастанию
     * @param string $linkDescending Адрес сортировки по убыванию
     */
    public static function drawUISwitchesSort(
        string          $text,
        string          $linkAscending,
        string          $linkDescending,
        UISwitchesSortDirection   $direction = UISwitchesSortDirection::None,
        UISwitchesSortButtonStyle $style = UISwitchesSortButtonStyle::Solid,
        UISwitchesSortButtonTheme $theme = UISwitchesSortButtonTheme::Light,
        string          $className = '',
    ): string {
        $buttons = SortButton::drawUISwitchesSortButton(
            true,
            "$text: по возрастанию",
            $linkAscending,
            $direction === UISwitchesSortDirection::Ascending,
            $style,
            theme: $theme,
        ) . SortButton::drawUISwitchesSortButton(
            false,
            "$text: по убыванию",
            $linkDescending,
            $direction === UISwitchesSortDirection::Descending,
            $style,
            theme: $theme,
        );

        // скользящий индикатор: копия пары стрелок цветом active, видна окном над выбранной (style.scss)
        $glide = '';
        foreach ([true, false] as $up) {
            $glide .= '<span class="sort-button sort-button_style_' . $style->value . ' sort-button_size_s sort-button-theme_'
                . $theme->value . ' active">' . renderIcon($style === UISwitchesSortButtonStyle::Solid
                    ? ($up ? 'triangle-up' : 'triangle-down')
                    : ($up ? 'chevron-s-up' : 'chevron-s-down'), 'sort-button__icon') . '</span>';
        }

        return static::draw(compact('text', 'buttons', 'className', 'glide') + [
            'theme' => $theme->value,
            'direction' => $direction->value,
        ]);
    }
}
