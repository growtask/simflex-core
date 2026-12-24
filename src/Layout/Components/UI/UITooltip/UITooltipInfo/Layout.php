<?php

namespace Simflex\Core\Layout\Components\UI\UITooltip\UITooltipInfo;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\Layout as UITooltipMain;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Иконка «i» с подсказкой (набор Figma Tooltip/info): кнопка icon-small flat и подсказка UITooltipMain
 */
class Layout extends LayoutBase
{
    /**
     * Иконка «i» с подсказкой (Tooltip/info): кнопка icon-small flat, подсказка справа
     * @param string $label Доступное имя кнопки
     */
    public static function drawUITooltipInfo(
        string          $text,
        UITooltipMainTheme    $theme = UITooltipMainTheme::Light,
        UITooltipMainPosition $position = UITooltipMainPosition::Left,
        string          $label = 'Подсказка',
    ): string {
        $button = ButtonIcon::drawUIButtonsIconSmall(
            icon: 'notify-info',
            label: $label,
            className: 'tooltip-info__button',
            theme: UIButtonsIconSmallTheme::from($theme->value),
            attributes: ['title' => ''],
        );

        return UITooltipMain::drawUITooltipMain($button, $text, $position, theme: $theme, className: 'tooltip-info');
    }
}
