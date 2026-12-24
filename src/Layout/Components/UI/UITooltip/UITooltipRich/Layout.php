<?php

namespace Simflex\Core\Layout\Components\UI\UITooltip\UITooltipRich;

use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\Layout as UITooltipMain;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainSide;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Расширенная подсказка (набор Figma Tooltip/rich): заголовок, текст и действие. Стили и скрипт общие с UITooltipMain (он подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    /**
     * Расширенная подсказка (Tooltip/rich): заголовок, текст и действие («Подробнее»); от простой отличается
     * тем, что на неё можно навести курсор и нажать ссылку действия
     * @param string $trigger HTML элемента, к которому относится подсказка
     * @param string $title Заголовок (экранируется)
     * @param string $text Пояснение (экранируется)
     * @param string $actionText Текст действия; пустой — без действия
     * @param string $actionLink Ссылка действия
     * @param string $icon Иконка перед заголовком; пустая — без иконки
     */
    public static function drawUITooltipRich(
        string          $trigger,
        string          $title,
        string          $text = '',
        string          $actionText = '',
        string          $actionLink = '',
        string          $icon = '',
        UITooltipMainPosition $position = UITooltipMainPosition::Top,
        UITooltipMainSide     $side = UITooltipMainSide::Center,
        UITooltipMainTheme    $theme = UITooltipMainTheme::Light,
        string          $className = '',
    ): string {
        UITooltipMain::initAssets();
        $id = UITooltipMain::nextId();
        $trigger = UITooltipMain::bindTrigger($trigger, $id);

        return static::draw(compact('trigger', 'title', 'text', 'actionText', 'actionLink', 'icon', 'id', 'className') + [
            'position' => $position->value,
            'side' => $side->value,
            'theme' => $theme->value,
        ]);
    }
}
