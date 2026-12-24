<?php

namespace Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem;

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTree\Layout as Tree;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTree\UISwitchesTreeSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTree\UISwitchesTreeTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Строка дерева (набор Figma Switches/tree-item): подпись с чекбоксом, счётчик и стрелка раскрытия. Живёт внутри
 * UISwitchesTree; отдельно показывает строку любого уровня. Стили и скрипт — у UISwitchesTree (подключается вместе с этим компонентом)
 */
class Layout extends LayoutBase
{
    /**
     * @param int $level Уровень вложенности 0–2 (отступ слева)
     * @param string $count Счётчик справа; пусто — без счётчика
     */
    public static function drawUISwitchesTreeItem(
        string          $label = '',
        string          $count = '',
        int             $level = 0,
        UISwitchesTreeItemExpand  $expand = UISwitchesTreeItemExpand::None,
        UISwitchesTreeItemState   $state = UISwitchesTreeItemState::Off,
        bool            $disabled = false,
        UISwitchesTreeSize        $size = UISwitchesTreeSize::Small,
        UISwitchesTreeTheme       $theme = UISwitchesTreeTheme::Light,
        string          $className = '',
    ): string {
        Tree::initAssets();
        $node = [
            'label' => $label,
            'value' => $label,
            'count' => $count,
            'disabled' => $disabled,
            'state' => $state->value,
        ];
        $control = Tree::drawUISwitchesTreeControl($node, '', $size, $theme);

        return static::draw(compact('label', 'count', 'disabled', 'control', 'className') + [
            'level' => max(0, min(2, $level)),
            'expand' => $expand->value,
            'size' => $size->value,
            'theme' => $theme->value,
        ]);
    }
}
