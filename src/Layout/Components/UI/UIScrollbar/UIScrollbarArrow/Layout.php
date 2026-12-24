<?php

namespace Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarArrow;

use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\Layout as UIScrollbarMain;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainSize;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Стрелка полосы прокрутки (набор Figma Scrollbar/arrow): живёт внутри UIScrollbarMain; отдельно показывает кнопку
 * во всех направлениях. Стили и скрипт — у UIScrollbarMain (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    public static function drawUIScrollbarArrow(
        UIScrollbarArrowStyle $style = UIScrollbarArrowStyle::Down,
        UIScrollbarMainSize       $size = UIScrollbarMainSize::Medium,
        UIScrollbarMainTheme      $theme = UIScrollbarMainTheme::Light,
        string              $className = '',
    ): string {
        UIScrollbarMain::initAssets();

        return static::draw(compact('className') + [
            'style' => $style->value,
            'size' => $size->value,
            'theme' => $theme->value,
        ]);
    }
}
