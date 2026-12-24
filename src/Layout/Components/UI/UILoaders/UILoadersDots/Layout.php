<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersDots;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Три точки загрузки (Figma Loaders/dots): лёгкий знак для коротких ожиданий внутри кнопки или строки.
 * Стиль и тема — те же enum'ы, что у LoaderIcon. animation: false — точки стоят (три ступени яркости)
 */
class Layout extends LayoutBase
{
    /**
     * @param string $label Текст для скринридера
     */
    public static function drawUILoadersDots(
        UILoadersDotsSize $size = UILoadersDotsSize::Medium,
        UILoadersMainStyle    $style = UILoadersMainStyle::Primary,
        UILoadersMainTheme    $theme = UILoadersMainTheme::Light,
        bool           $animation = true,
        string         $label = 'Загрузка',
        string         $className = '',
    ): string {
        return static::draw(compact('animation', 'label', 'className') + [
            'size' => $size->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
