<?php

namespace Simflex\Core\Layout\Components\UI\UISeparator;

use Simflex\Core\Layout\LayoutBase;

/**
 * Линия-разделитель. По умолчанию декоративная (aria-hidden); decorative: false — смысловой разделитель
 * (role="separator" с aria-orientation).
 */
class Layout extends LayoutBase
{
    public static function drawUISeparator(
        string                 $className = '',
        UISeparatorOrientation $orientation = UISeparatorOrientation::Horizontal,
        UISeparatorTheme       $theme = UISeparatorTheme::Light,
        array                  $attributes = [],
        bool                   $decorative = true
    ): string {
        return static::draw(
            compact(
                'className',
                'decorative',
                'attributes'
            ) + [
                'orientation' => $orientation->value,
                'theme' => $theme->value,
            ]
        );
    }
}
