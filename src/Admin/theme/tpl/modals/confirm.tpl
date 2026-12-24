<?php

/**
 * Окно подтверждения для sfAdmin.confirm(message, {title, confirmText, danger}) (theme/js/modals.js)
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
    id: 'sf-modal-confirm',
    title: 'Подтвердите действие',
    text: ' ',
    footer: Button::drawUIButtonsMain(
        text: 'Да',
        size: UIButtonsMainSize::Small,
        theme: $buttonTheme,
        attributes: ['data-sf-confirm' => 'yes'],
    ) . Button::drawUIButtonsMain(
        text: 'Отмена',
        style: UIButtonsMainStyle::Outline,
        size: UIButtonsMainSize::Small,
        theme: $buttonTheme,
        attributes: ['data-sf-confirm' => 'no'],
    ),
    theme: BaseModalMainTheme::from($page->getTheme()),
    alert: true,
) ?>
