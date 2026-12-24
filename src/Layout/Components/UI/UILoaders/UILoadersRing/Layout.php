<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersRing;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Круглый прогресс (Figma Loaders/ring): доля или оценка в компактном виде, role="progressbar"
 */
class Layout extends LayoutBase
{
    /**
     * Кольцо: доля или оценка в компактном виде
     * @param bool $showValue Показать проценты внутри кольца
     */
    public static function drawUILoadersRing(
        int           $value = 0,
        bool          $showValue = true,
        UILoadersProgressSize  $size = UILoadersProgressSize::Medium,
        UILoadersProgressStyle $style = UILoadersProgressStyle::Primary,
        UILoadersProgressTheme $theme = UILoadersProgressTheme::Light,
        string        $label = 'Выполнено',
        string        $className = '',
    ): string {
        return static::draw([
            'value' => self::clamp($value),
            'showValue' => $showValue,
            'label' => $label,
            'className' => $className,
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
