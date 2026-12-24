<?php

namespace Simflex\Core\Layout\Components\UI\UISelector\UISelectorItem;

use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\Layout as UISelectorMain;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainSize;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainStyle;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Вариант селектора (набор Figma Selector/item): один сегмент. Живёт внутри UISelectorMain; отдельно показывает
 * сегмент во всех стилях, размерах и состояниях. Стили и скрипт — у UISelectorMain (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    /**
     * @param string $text Подпись
     * @param string $icon Иконка слева
     * @param string $badge Бейдж справа
     * @param bool $active Сегмент выбран
     */
    public static function drawUISelectorItem(
        string        $text = '',
        string        $icon = '',
        string        $badge = '',
        bool          $active = false,
        bool          $disabled = false,
        UISelectorMainStyle $style = UISelectorMainStyle::Filled,
        UISelectorMainSize  $size = UISelectorMainSize::Medium,
        UISelectorMainTheme $theme = UISelectorMainTheme::Light,
        string        $className = '',
    ): string {
        UISelectorMain::initAssets();

        return static::draw(compact('text', 'icon', 'badge', 'active', 'disabled', 'className') + [
            'style' => $style->value,
            'size' => $size->value,
            'theme' => $theme->value,
        ]);
    }
}
