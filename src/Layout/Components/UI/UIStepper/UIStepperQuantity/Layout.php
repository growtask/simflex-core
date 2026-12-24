<?php

namespace Simflex\Core\Layout\Components\UI\UIStepper\UIStepperQuantity;

use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\Layout as UIStepperMain;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainFill;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainSize;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainStyle;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Счётчик количества для корзины (набор Figma Stepper/quantity): минимум 1, предел — остаток на складе.
 * Разметка, стили и скрипт общие с UIStepperMain
 */
class Layout extends LayoutBase
{
    /**
     * @param int|null $stock Остаток: больше этого числа выбрать нельзя; null — без ограничения
     */
    public static function drawUIStepperQuantity(
        string       $name = 'quantity',
        int          $value = 1,
        ?int         $stock = null,
        UIStepperMainSize  $size = UIStepperMainSize::Small,
        UIStepperMainStyle $style = UIStepperMainStyle::Default,
        UIStepperMainFill  $fill = UIStepperMainFill::Filled,
        UIStepperMainTheme $theme = UIStepperMainTheme::Light,
        bool         $disabled = false,
        string       $label = 'Количество',
        string       $className = '',
    ): string {
        $value = max(1, $stock !== null ? min($stock, $value) : $value);

        return UIStepperMain::drawUIStepperMain(
            name: $name,
            value: $value,
            min: 1,
            max: $stock,
            label: $label,
            size: $size,
            style: $style,
            fill: $fill,
            theme: $theme,
            disabled: $disabled,
            className: $className,
        );
    }
}
