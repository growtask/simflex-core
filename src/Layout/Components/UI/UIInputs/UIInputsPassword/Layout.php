<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPassword;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле пароля с кнопкой «показать» (набор Figma Inputs/password): TextInput вида Password; разметка, стили и скрипт общие с UIInputsMain
 */
class Layout extends LayoutBase
{
    /**
     * @param array<string,string> $attributes Атрибуты input (name, required, disabled и т. д.)
     */
    public static function drawUIInputsPassword(
        string               $placeholder = '',
        string               $labelText = '',
        UIInputsMainLabelPos $labelPos = UIInputsMainLabelPos::Hidden,
        UIInputsMainStyle    $style = UIInputsMainStyle::Filled,
        UIInputsMainSize     $size = UIInputsMainSize::Medium,
        UIInputsMainTheme    $theme = UIInputsMainTheme::Light,
        string               $value = '',
        string               $error = '',
        bool                 $success = false,
        string               $id = '',
        array                $attributes = [],
        string               $className = '',
    ): string {
        return TextInput::drawUIInputsMain(
            className: $className,
            placeholder: $placeholder,
            labelText: $labelText,
            labelPos: $labelPos,
            style: $style,
            size: $size,
            theme: $theme,
            id: $id,
            attributes: $attributes,
            kind: UIInputsMainKind::Password,
            value: $value,
            error: $error,
            success: $success,
        );
    }
}
