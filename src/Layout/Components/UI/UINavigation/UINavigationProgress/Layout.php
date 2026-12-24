<?php

namespace Simflex\Core\Layout\Components\UI\UINavigation\UINavigationProgress;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\Layout as Progress;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Прогресс чтения (Figma Article/progress): полоса 4 px (UILoadersProgress), заполняется при прокрутке статьи (script.js).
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
    public static function drawUINavigationProgress(
        int                       $value = 0,
        string                    $target = '',
        bool                      $fixed = true,
        bool                      $track = true,
        string                    $label = 'Прочитано',
        UINavigationProgressTheme $theme = UINavigationProgressTheme::Light,
        string                    $className = '',
        array                     $attributes = [],
    ): string {
        if ($track) {
            $attributes += ['data-navigation-progress' => $target];
        }

        return static::draw(compact('fixed', 'className', 'attributes') + [
            'theme' => $theme->value,
            'bar' => Progress::drawUILoadersProgress(
                $value,
                size: UILoadersProgressSize::Small,
                theme: UILoadersProgressTheme::from($theme->value),
                label: $label,
            ),
        ]);
    }
}
