<?php

/**
 * Кнопки панели действий списка (компонент макета table-bar): Добавить, Редактировать (одна запись; несколько —
 * при групповом редактировании), Копировать, Удалить (с подтверждением). Доступность по числу выбранных
 * записей — theme/js/list.js. Разделы добавляют свои кнопки после parent::showActions()
 * @var \Simflex\Core\Admin\Table\Table $this
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$theme = UIButtonsMainTheme::from(Page::get()->getTheme());
$action = fn(string $id, string $text, string $icon, string $action, array $attributes = []) => Button::drawUIButtonsMain(
    className: 'table-bar__button',
    text: $text,
    style: UIButtonsMainStyle::Secondary,
    size: UIButtonsMainSize::Small,
    theme: $theme,
    attributes: $attributes + ['id' => $id, 'data-sf-list-action' => $action],
    loader: true,
    iconLeft: $icon,
    disabled: true,
);
?>
<?php if ($this->canAdd): ?>
    <?= Button::drawUIButtonsMain(
        className: 'table-bar__button table-bar__add',
        text: 'Добавить',
        link: '?action=form',
        size: UIButtonsMainSize::Small,
        theme: $theme,
        iconLeft: 'plus',
    ) ?>
<?php endif ?>
<?php if ($this->canEdit): ?>
    <?= $action('btn-control-edit', 'Редактировать', 'pencil-line', 'edit', [
        'data-sf-group' => $this->canEditGroup ? '1' : '0',
    ]) ?>
<?php endif ?>
<?php if ($this->canAdd && $this->canCopy): ?>
    <?= $action('btn-control-copy', 'Копировать', 'copy', 'copy') ?>
<?php endif ?>
<?php if ($this->canDelete): ?>
    <?= $action('btn-control-delete', 'Удалить', 'trash', 'delete') ?>
<?php endif ?>
