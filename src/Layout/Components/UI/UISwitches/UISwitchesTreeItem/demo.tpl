<?php

/**
 * Демо UISwitchesTreeItem: уровень × раскрытие × выбор (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem\Layout as TreeItem;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem\UISwitchesTreeItemExpand;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTreeItem\UISwitchesTreeItemState;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTree\UISwitchesTreeSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesTree\UISwitchesTreeTheme;

$treeTheme = UISwitchesTreeTheme::from($theme);

?>
<?php foreach (UISwitchesTreeSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <?php foreach ([0, 1, 2] as $level): ?>
        <div class="ui-showcase__row">
            <?php foreach (UISwitchesTreeItemState::cases() as $state): ?>
                <?= TreeItem::drawUISwitchesTreeItem('Категория', '12', $level, $level < 2 ? UISwitchesTreeItemExpand::Collapsed : UISwitchesTreeItemExpand::None, $state, size: $size, theme: $treeTheme) ?>
            <?php endforeach; ?>
            <?= TreeItem::drawUISwitchesTreeItem('Раскрыта', '4', $level, UISwitchesTreeItemExpand::Expanded, UISwitchesTreeItemState::Partial, size: $size, theme: $treeTheme) ?>
            <?= TreeItem::drawUISwitchesTreeItem('Недоступна', disabled: true, level: $level, size: $size, theme: $treeTheme) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
