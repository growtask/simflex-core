<?php

/**
 * Поле даты, даты и времени или времени (Inputs/date + Calendar): маска и календарь под полем.
 * Значение — в формате поля: ДД.ММ.ГГГГ, ДД.ММ.ГГГГ ЧЧ:ММ, ЧЧ:ММ (getPOST() поля переводит его в формат БД)
 * @var \Simflex\Core\Admin\Fields\Field $this
 * @var string $name
 * @var string $value
 * @var \Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind $kind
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
    className: 'form-input__text form-input__date',
    size: UIInputsMainSize::Small,
    theme: UIInputsMainTheme::from(Page::get()->getTheme()),
    id: 'field-' . $name . '-' . substr(md5((string)$this->table), 0, 6),
    attributes: $attributes,
    kind: $kind,
    value: $value,
) ?>
