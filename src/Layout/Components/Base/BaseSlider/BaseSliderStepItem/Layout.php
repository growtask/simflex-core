<?php

namespace Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStepItem;

use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\Layout as BaseSliderStep;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepSize;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepTheme;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Одна полоска индикатора прокрутки (Figma Base/slider/step-item): активная длиннее и темнее. Обычно полоски выводит
 * BaseSliderStep; отдельная полоска нужна, когда индикатор собирается вручную. Стили — у BaseSliderStep
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $active Активная полоска (текущее положение)
     * @param string $className Дополнительные CSS-классы
     */
    public static function drawBaseSliderStepItem(
        bool                $active = false,
        BaseSliderStepSize  $size = BaseSliderStepSize::Medium,
        BaseSliderStepTheme $theme = BaseSliderStepTheme::Light,
        string              $className = '',
    ): string {
        // стили полоски — в BaseSliderStep (полоска ставится внутрь .step-indicator)
        LayoutManager::useLayout(BaseSliderStep::class);

        return static::draw([
            'active' => $active,
            'size' => $size->value,
            'theme' => $theme->value,
            'className' => $className,
        ]);
    }
}
