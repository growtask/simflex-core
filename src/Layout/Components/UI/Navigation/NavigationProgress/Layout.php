<?php

namespace Simflex\Core\Layout\Components\UI\Navigation\NavigationProgress;

use Simflex\Core\Layout\Components\UI\Loader\LoaderProgress\Layout as Progress;
use Simflex\Core\Layout\Components\UI\Loader\LoaderProgress\LoaderProgressSize;
use Simflex\Core\Layout\Components\UI\Loader\LoaderProgress\LoaderProgressTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Прогресс чтения (Figma Article/progress): полоса 4 px (LoaderProgress), заполняется при прокрутке статьи (script.js).
 *
 * Классы-связи с Figma: .navigation-progress.
 */
class Layout extends LayoutBase
{
    /**
     * @param int $value Начальное значение 0-100
     * @param string $target CSS-селектор статьи; пусто - вся страница
     * @param bool $fixed Закрепить у верхнего края окна (отступ под шапкой - --navigation-progress-top)
     * @param bool $track Следить за прокруткой; false - значение задаётся только $value
     */
    public static function drawNavigationProgress(
        int                     $value = 0,
        string                  $target = '',
        bool                    $fixed = true,
        bool                    $track = true,
        string                  $label = 'Прочитано',
        NavigationProgressTheme $theme = NavigationProgressTheme::Light,
        string                  $className = '',
        array                   $attributes = [],
    ): string {
        if ($track) {
            $attributes += ['data-navigation-progress' => $target];
        }

        return static::draw(compact('fixed', 'className', 'attributes') + [
            'theme' => $theme->value,
            'bar' => Progress::drawLoaderProgress(
                $value,
                size: LoaderProgressSize::Small,
                theme: LoaderProgressTheme::from($theme->value),
                label: $label,
            ),
        ]);
    }
}
