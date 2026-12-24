<?php

namespace Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem;

/** Выбор строки дерева: Partial — выбрана часть вложенных */
enum UISwitchesTreeItemState: string
{
    case Off = 'off';
    case On = 'on';
    case Partial = 'partial';
}
