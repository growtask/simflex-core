<?php

/**
 * Действия строки списка (компоненты макета td type=controls, more): изменить, удалить, «Ещё» → сведения о
 * записи. Удаление — с подтверждением (theme/js/list.js). Класс .table__body-item-btns — точка расширения:
 * разделы добавляют в него свои кнопки
 * @var \Simflex\Core\Admin\Table\Table $this
 * @var array $row
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainSize;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\Layout as Dropdown;

$theme = Page::get()->getTheme();
$iconTheme = UIButtonsIconSmallTheme::from($theme);
$id = $row[$this->pk->name];
?>
<div class="table__body-item-btns row-actions">
    <?php if ($this->canEdit): ?>
        <div class="tooltip-row1-edit"><?= ButtonIcon::drawUIButtonsIconSmall(
            icon: 'pencil-line',
            label: 'Редактировать',
            style: UIButtonsIconSmallStyle::Secondary,
            theme: $iconTheme,
            link: '?action=form&' . rawurlencode($this->pk->name) . '=' . rawurlencode((string)$id),
        ) ?></div>
    <?php endif ?>
    <?php if ($this->canDelete): ?>
        <div class="tooltip-row1-delete"><?= ButtonIcon::drawUIButtonsIconSmall(
            icon: 'trash',
            label: 'Удалить',
            style: UIButtonsIconSmallStyle::Secondary,
            theme: $iconTheme,
            attributes: ['data-sf-row-delete' => '?action=delete&rows[]=' . rawurlencode((string)$id)],
        ) ?></div>
    <?php endif ?>
    <div class="tooltip-row1-info"><?= Dropdown::drawUIDropdownMainMenu(
        ButtonIcon::drawUIButtonsIconSmall(
            icon: 'dots-vertical',
            label: 'Ещё',
            style: UIButtonsIconSmallStyle::Secondary,
            theme: $iconTheme,
        ),
        [['text' => 'Информация', 'icon' => 'notify-info', 'attributes' => ['data-sf-row-info' => (string)$id]]],
        size: UIDropdownMainSize::ExtraSmall,
        theme: UIDropdownMainTheme::from($theme),
        label: 'Действия с записью ' . $id,
    ) ?></div>
</div>
