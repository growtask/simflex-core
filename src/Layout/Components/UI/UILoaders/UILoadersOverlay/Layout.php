<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersOverlay;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\Layout as LoaderIcon;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Загрузка-подложка поверх блока (Figma Loaders/overlay): полупрозрачная вуаль со спиннером закрывает блок, пока
 * он обновляется, чтобы посетитель не действовал по старым данным. Ставится поверх блока, а не всей страницы.
 * Вуаль растягивается на обёртку (position: relative), блок внутри получает aria-busy и становится неактивным
 */
class Layout extends LayoutBase
{
    /**
     * @param string $content HTML блока, который обновляется
     * @param bool $active Показать вуаль; false — только обёртка (скрипт страницы включает её классом loader-overlay_active)
     * @param string $label Текст для скринридера
     */
    public static function drawUILoadersOverlay(
        string      $content,
        bool        $active = true,
        UILoadersMainTheme $theme = UILoadersMainTheme::Light,
        string      $label = 'Загрузка',
        string      $className = '',
    ): string {
        $loader = LoaderIcon::drawUILoadersMain(UILoadersMainSize::Medium, UILoadersMainStyle::Primary, $theme, $label);

        return static::draw(compact('content', 'active', 'loader', 'className') + ['theme' => $theme->value]);
    }
}
