<?php

/**
 * Сведения о записи (Modal/main): таблица «поле — значение» загружается скриптом (?action=showDetail) в
 * .modal-info__talbe-wrapper, ссылка «Редактировать» — .modal-info__btn-edit (window.openInfoModal())
 * @var \Simflex\Core\Admin\Page $page
 */

use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\Layout as Modal;
use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\BaseModalMainSize;
use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\BaseModalMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

?>
<?= Modal::drawBaseModalMain(
    id: 'sf-modal-info',
    title: 'Информация',
    content: '<div class="modal-info__talbe-wrapper"></div>',
    footer: Button::drawUIButtonsMain(
        className: 'modal-info__btn-edit',
        text: 'Редактировать',
        link: '#',
        size: UIButtonsMainSize::Small,
        theme: UIButtonsMainTheme::from($page->getTheme()),
        iconLeft: 'pencil-line',
    ),
    size: BaseModalMainSize::Medium,
    theme: BaseModalMainTheme::from($page->getTheme()),
) ?>
