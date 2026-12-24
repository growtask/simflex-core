<?php

/**
 * Переключатель в ячейке списка: меняет значение сразу (action=boolChange, theme/js/list.js)
 * @var bool $checked
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\Layout as Toggle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesToggleSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesToggleTheme;

$attributes = ['data-sf-bool-change' => '', 'aria-label' => strip_tags($this->label)];
if ($checked) {
    $attributes['checked'] = 'checked';
}
?>
<?= Toggle::drawUISwitchesToggle(
    className: 'td-toggle',
    icon: false,
    size: UISwitchesToggleSize::Small,
    theme: UISwitchesToggleTheme::from(Page::get()->getTheme()),
    attributes: $attributes,
) ?>
