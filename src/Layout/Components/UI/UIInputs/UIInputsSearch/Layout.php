<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsSearch;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле поиска (Figma Inputs/search): поле ввода с иконкой лупы слева и кнопкой очистки справа.
 * Размеры, стили, темы и положение подписи те же, что у TextInput (его enum'ы). Поле помечено role="searchbox",
 * на мобильных клавиатура показывает кнопку «Найти»
 */
class Layout extends LayoutBase
{
    /**
     * @param string $name Атрибут name поля
     * @param string $id Идентификатор поля; пусто — вычисляется
     * @param array<string,string> $attributes Атрибуты input (required, disabled и т. д.)
     */
    public static function drawUIInputsSearch(
        string               $name = 'q',
        string               $value = '',
        string               $placeholder = 'Поиск',
        string               $labelText = '',
        UIInputsMainLabelPos $labelPos = UIInputsMainLabelPos::Hidden,
        UIInputsMainStyle    $style = UIInputsMainStyle::Filled,
        UIInputsMainSize     $size = UIInputsMainSize::Medium,
        UIInputsMainTheme    $theme = UIInputsMainTheme::Light,
        string               $id = '',
        string               $className = '',
        array                $attributes = [],
    ): string {
        return TextInput::drawUIInputsMain(
            className: trim('search-input ' . $className),
            placeholder: $placeholder,
            labelText: $labelText,
            labelPos: $labelPos,
            style: $style,
            size: $size,
            theme: $theme,
            icon: 'search',
            id: $id,
            attributes: $attributes + [
                'name' => $name,
                'role' => 'searchbox',
                'inputmode' => 'search',
                'enterkeyhint' => 'search',
                'autocomplete' => 'off',
            ],
            value: $value,
        );
    }
}
