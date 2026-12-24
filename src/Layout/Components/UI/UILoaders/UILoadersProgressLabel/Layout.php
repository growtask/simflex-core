<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgressLabel;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Полоса прогресса с процентами (Figma Loaders/progress-label): заполнение идёт фоном под подписью, role="progressbar"
 */
class Layout extends LayoutBase
{
    /**
     * Полоса с процентами: заполнение идёт фоном под подписью
     * @param string $text Подпись справа от процентов (имя файла, этап); экранируется
     */
    public static function drawUILoadersProgressLabel(
        int                $percent = 0,
        string             $text = '',
        UILoadersProgressLabelStyle $style = UILoadersProgressLabelStyle::Progress,
        UILoadersProgressSize       $size = UILoadersProgressSize::Medium,
        UILoadersProgressTheme      $theme = UILoadersProgressTheme::Light,
        string             $className = '',
    ): string {
        return static::draw([
            'value' => self::clamp($percent),
            'text' => $text,
            'className' => $className,
            'labelStyle' => $style->value,
            'size' => $size->value,
            'theme' => $theme->value,
        ]);
    }

    private static function clamp(int $value): int
    {
        return max(0, min(100, $value));
    }
}
