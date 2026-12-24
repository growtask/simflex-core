<?php

namespace Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem;

/** Раскрытие строки дерева (набор Figma Switches/tree-item) */
enum UISwitchesTreeItemExpand: string
{
    case None = 'none';
    case Collapsed = 'collapsed';
    case Expanded = 'expanded';
}
