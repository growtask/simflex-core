<?php

namespace Simflex\Core\Layout\Components\UI\UITabs\UITabsDisabled;

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as UITabsMain;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Недоступная вкладка (набор Figma Tabs/disabled): раздел есть, но сейчас недоступен. Разметка и стили общие с UITabsMain
 * (у button атрибут disabled, у ссылки aria-disabled без href и вне порядка фокуса)
 */
class Layout extends LayoutBase
{
    public static function drawUITabsDisabled(
        string   $text = '',
        string   $link = '',
        string   $iconLeft = '',
        string   $iconRight = '',
        string   $badge = '',
        UITabsMainStyle $style = UITabsMainStyle::Primary,
        UITabsMainSize  $size = UITabsMainSize::Medium,
        UITabsMainTheme $theme = UITabsMainTheme::Light,
        string   $className = '',
    ): string {
        return UITabsMain::drawUITabsMain(
            className: $className,
            text: $text,
            link: $link,
            iconLeft: $iconLeft,
            iconRight: $iconRight,
            badge: $badge,
            style: $style,
            size: $size,
            theme: $theme,
            disabled: true,
        );
    }
}
