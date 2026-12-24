<?php

namespace Simflex\Core\Layout\Components\UI\UIRange\UIRangeDot;

use Simflex\Core\Layout\Components\UI\UIRange\UIRangeMain\Layout as UIRangeMain;
use Simflex\Core\Layout\Components\UI\UIRange\UIRangeMain\UIRangeMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Ручка ползунка (набор Figma Range/dot): живёт внутри UIRangeMain; отдельно показывает ручку на коротком треке.
 * Стили и скрипт — у UIRangeMain (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    /**
     * @param int $value Положение ручки на шкале 0–100
     * @param bool $tooltip Показывать значение над ручкой
     */
    public static function drawUIRangeDot(
        int        $value = 50,
        bool       $tooltip = true,
        bool       $disabled = false,
        UIRangeMainTheme $theme = UIRangeMainTheme::Light,
        string     $className = '',
    ): string {
        UIRangeMain::initAssets();

        return static::draw(compact('tooltip', 'disabled', 'className') + [
            'value' => max(0, min(100, $value)),
            'theme' => $theme->value,
        ]);
    }
}
