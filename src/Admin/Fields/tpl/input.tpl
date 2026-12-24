<?php

/**
 * Поле ввода формы (Inputs/main)
 * @var string $name
 * @var mixed $value
 * @var string $placeholder
 * @var bool $readonly
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$attributes = ['name' => $name, 'aria-label' => strip_tags((string)$this->label)];
if ($readonly) {
    $attributes['readonly'] = 'readonly';
}
?>
<?= TextInput::drawUIInputsMain(
    className: 'form-input__text',
    placeholder: (string)$placeholder,
    size: UIInputsMainSize::Small,
    theme: UIInputsMainTheme::from(Page::get()->getTheme()),
    reset: !$readonly,
    id: 'field-' . $name . '-' . substr(md5((string)$this->table), 0, 6),
    attributes: $attributes,
    value: (string)$value,
) ?>
