<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersInline;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\Layout as LoaderIcon;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Загрузка в строке с текстом (Figma Loaders/inline): спиннер и подпись, что именно грузится. Одна строка;
 * тема — UILoadersMainTheme. Подпись экранируется
 */
class Layout extends LayoutBase
{
    public static function drawUILoadersInline(
        string          $text = 'Загрузка…',
        UILoadersInlineSize $size = UILoadersInlineSize::Medium,
        UILoadersMainTheme     $theme = UILoadersMainTheme::Light,
        string          $className = '',
    ): string {
        $loader = LoaderIcon::drawUILoadersMain(
            match ($size) {
                UILoadersInlineSize::Small => UILoadersMainSize::ExtraSmall,
                UILoadersInlineSize::Medium => UILoadersMainSize::Small,
                UILoadersInlineSize::Large => UILoadersMainSize::Medium,
            },
            UILoadersMainStyle::Primary,
            $theme,
            label: $text,
        );

        return static::draw(compact('text', 'loader', 'className') + [
            'size' => $size->value,
            'theme' => $theme->value,
        ]);
    }
}
