<?php

namespace Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain;

use Simflex\Core\Layout\LayoutBase;

/**
 * Маркер состояния (набор Figma Marker/main): мягкий квадрат с иконкой.
 * Цвет не единственный носитель смысла: у каждого стиля своя иконка; с label маркер озвучивается как статус.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $icon Иконка спрайта; пусто — иконка стиля (у load — спиннер)
     * @param string $label Текстовое название состояния для скринридеров (role="status")
     */
    public static function drawUIMarkerMain(
        string            $className = '',
        string            $icon = '',
        UIMarkerMainSize  $size = UIMarkerMainSize::Medium,
        array             $attributes = [],
        UIMarkerMainStyle $style = UIMarkerMainStyle::Main,
        UIMarkerMainTheme $theme = UIMarkerMainTheme::Light,
        string            $label = ''
    ): string {
        // галочка стилей main и success по умолчанию рисуется линией при появлении (svg.marker__check в layout.tpl)
        $drawn = $icon === '' && in_array($style, [UIMarkerMainStyle::Main, UIMarkerMainStyle::Success], true);
        if ($icon === '') {
            $icon = $style->getIcon();
        }

        return static::draw(
            compact(
                'className',
                'icon',
                'label',
                'attributes',
                'drawn'
            ) + [
                'size' => $size->value,
                'style' => $style->value,
                'theme' => $theme->value,
            ]
        );
    }
}
