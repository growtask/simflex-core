<?php

/**
 * Демо UIDropdownInput: размер, с поиском и недоступное (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainSize;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownInput\Layout as UIDropdownInput;

$dropdownTheme = UIDropdownMainTheme::from($theme);
$options = ['red' => 'Красный', 'green' => 'Зелёный', 'blue' => 'Синий'];

?>
<?php foreach (UIDropdownMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row ui-showcase__row_dropdowns">
        <span class="ui-showcase__field"><?= UIDropdownInput::drawUIDropdownInput('color-' . $size->value, $options, size: $size, theme: $dropdownTheme, attributes: ['aria-label' => 'Цвет']) ?></span>
        <span class="ui-showcase__field"><?= UIDropdownInput::drawUIDropdownInput('color-s-' . $size->value, $options, 'green', size: $size, theme: $dropdownTheme, search: true, attributes: ['aria-label' => 'Цвет']) ?></span>
        <span class="ui-showcase__field"><?= UIDropdownInput::drawUIDropdownInput('color-d-' . $size->value, $options, size: $size, theme: $dropdownTheme, disabled: true, attributes: ['aria-label' => 'Цвет']) ?></span>
    </div>
<?php endforeach; ?>
