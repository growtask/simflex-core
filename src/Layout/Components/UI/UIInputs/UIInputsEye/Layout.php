<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsEye;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\LayoutBase;

/**
 * Кнопка «глаз» поля пароля (набор Figma Inputs/eye): показывает или скрывает введённые символы. Это UIButtonsIconSmall
 * с aria-pressed; внутри поля пароля её ставит UIInputsMain (видом Password)
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $active Пароль показан (aria-pressed)
     */
    public static function drawUIInputsEye(
        bool            $active = false,
        bool            $disabled = false,
        UIButtonsIconSmallTheme $theme = UIButtonsIconSmallTheme::Light,
        string          $className = '',
    ): string {
        return ButtonIcon::drawUIButtonsIconSmall(
            icon: 'eye',
            label: $active ? 'Скрыть пароль' : 'Показать пароль',
            className: trim('text-input__password-toggle ' . $className),
            style: UIButtonsIconSmallStyle::Flat,
            theme: $theme,
            attributes: ['aria-pressed' => $active ? 'true' : 'false', 'title' => ''],
            disabled: $disabled,
        );
    }
}
