<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress;

use Simflex\Core\Layout\LayoutBase;

/**
 * Полоса прогресса (Figma Loaders/progress): role="progressbar", значение 0–100 ограничивается.
 * Для неизвестной длительности — Indeterminate. Остальные виды прогресса — UILoadersProgressLabel, UILoadersRing, UILoadersSteps
 */
class Layout extends LayoutBase
{
    /**
     * @param int $value Доля выполненного, 0–100 (у Indeterminate не нужна)
     * @param bool $animation Indeterminate: бегущая полоса; false — полоса стоит
     * @param string $label Доступное имя
     */
    public static function drawUILoadersProgress(
        int           $value = 0,
        UILoadersProgressType  $type = UILoadersProgressType::Determinate,
        UILoadersProgressSize  $size = UILoadersProgressSize::Medium,
        UILoadersProgressStyle $style = UILoadersProgressStyle::Primary,
        UILoadersProgressTheme $theme = UILoadersProgressTheme::Light,
        bool          $animation = true,
        string        $label = 'Выполнено',
        string        $className = '',
    ): string {
        return static::draw([
            'value' => self::clamp($value),
            'label' => $label,
            'animation' => $animation,
            'className' => $className,
            'type' => $type->value,
            'size' => $size->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }

    private static function clamp(int $value): int
    {
        return max(0, min(100, $value));
    }
}
