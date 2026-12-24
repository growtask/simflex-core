<?php

namespace Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownInput;

use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainSize;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\Layout as UIDropdownMain;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле, раскрывающее выпадающую панель (набор Figma Dropdown/input): выбор из списка вместо ввода текста.
 * Поле-селект UIDropdownMain::drawUIDropdownMainSelect(); разметка, стили и скрипт общие с UIDropdownMain
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int|string, string> $options Значение => подпись
     * @param string|int|null $value Выбранное значение; null — виден placeholder
     */
    public static function drawUIDropdownInput(
        string          $name,
        array           $options,
        string|int|null $value = null,
        string          $placeholder = 'Выберите',
        UIDropdownMainSize    $size = UIDropdownMainSize::Medium,
        UIDropdownMainTheme   $theme = UIDropdownMainTheme::Light,
        bool            $search = false,
        bool            $disabled = false,
        string          $className = '',
        array           $attributes = [],
    ): string {
        return UIDropdownMain::drawUIDropdownMainSelect(
            name: $name,
            options: $options,
            value: $value,
            placeholder: $placeholder,
            size: $size,
            theme: $theme,
            search: $search,
            disabled: $disabled,
            className: $className,
            attributes: $attributes,
        );
    }
}
