<?php

/**
 * Пароль (Inputs/password): значение не выводится, пустое поле — пароль не меняется; кнопка «Показать пароль»
 * @var string $name
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

?>
<?= TextInput::drawUIInputsMain(
    className: 'form-input__text',
    placeholder: 'Оставьте пустым, если не требуется изменить',
    size: UIInputsMainSize::Small,
    theme: UIInputsMainTheme::from(Page::get()->getTheme()),
    id: 'field-' . $name,
    attributes: ['name' => $name, 'autocomplete' => 'new-password', 'aria-label' => strip_tags((string)$this->label)],
    kind: UIInputsMainKind::Password,
) ?>
