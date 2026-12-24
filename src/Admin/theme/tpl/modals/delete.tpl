<?php

/**
 * Подтверждение удаления (Modal/main, role="alertdialog"): опасная кнопка не главная. Кнопки подставляет скрипт
 * списка в .modal-delete__btns (window.openDeleteModal())
 * @var \Simflex\Core\Admin\Page $page
 */

use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\Layout as Modal;
use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\BaseModalMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$buttonTheme = UIButtonsMainTheme::from($page->getTheme());
?>
<?= Modal::drawBaseModalMain(
    id: 'sf-modal-delete',
    title: 'Удалить запись?',
    text: 'Действие нельзя отменить.',
    footer: '<div class="modal-delete__btns">'
        . Button::drawUIButtonsMain(text: 'Удалить', style: UIButtonsMainStyle::Secondary, size: UIButtonsMainSize::Small, theme: $buttonTheme)
        . Button::drawUIButtonsMain(
            text: 'Отмена',
            style: UIButtonsMainStyle::Outline,
            size: UIButtonsMainSize::Small,
            theme: $buttonTheme,
            attributes: ['data-modal-close' => ''],
        )
        . '</div>',
    theme: BaseModalMainTheme::from($page->getTheme()),
    alert: true,
) ?>
