<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsLogin;

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле логина (Figma Inputs/login): поле ввода с иконкой пользователя слева и кнопкой очистки справа.
 * Размеры, стили, темы и положение подписи те же, что у TextInput (его enum'ы), состояния — ошибка и успех
 */
class Layout extends LayoutBase
{
    /**
     * @param string $name Атрибут name поля
     * @param string $error Текст ошибки под полем
     * @param string $id Идентификатор поля; пусто — вычисляется
     * @param array<string,string> $attributes Атрибуты input (required, disabled и т. д.)
     */
    public static function drawUIInputsLogin(
        string               $name = 'login',
        string               $value = '',
        string               $placeholder = 'Логин',
        string               $labelText = '',
        UIInputsMainLabelPos $labelPos = UIInputsMainLabelPos::Hidden,
        UIInputsMainStyle    $style = UIInputsMainStyle::Filled,
        UIInputsMainSize     $size = UIInputsMainSize::Medium,
        UIInputsMainTheme    $theme = UIInputsMainTheme::Light,
        string               $error = '',
        bool                 $success = false,
        string               $id = '',
        string               $className = '',
        array                $attributes = [],
    ): string {
        return TextInput::drawUIInputsMain(
            className: trim('login-input ' . $className),
            placeholder: $placeholder,
            labelText: $labelText,
            labelPos: $labelPos,
            style: $style,
            size: $size,
            theme: $theme,
            icon: 'user',
            id: $id,
            attributes: $attributes + [
                'name' => $name,
                'autocomplete' => 'username',
                'autocapitalize' => 'off',
                'spellcheck' => 'false',
            ],
            value: $value,
            error: $error,
            success: $success,
        );
    }
}
