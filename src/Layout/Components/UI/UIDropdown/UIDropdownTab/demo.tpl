<?php

/**
 * Демо UIDropdownTab: размеры × стили, тема меню, активная, отключённая, с иконкой и бейджем
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownTab\UIDropdownTabMenuTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownTab\UIDropdownTabSize;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownTab\UIDropdownTabStyle;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownTab\UIDropdownTabTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownTab\Layout as UIDropdownTab;

$tabTheme = UIDropdownTabTheme::from($theme);
$options = [
    ['value' => 'phones', 'text' => 'Телефоны', 'link' => '#phones'],
    ['value' => 'tv', 'text' => 'Телевизоры', 'link' => '#tv', 'badge' => 'new'],
    ['value' => 'laptops', 'text' => 'Ноутбуки', 'link' => '#laptops'],
];

?>
<?php foreach (UIDropdownTabSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row ui-showcase__row_dropdowns">
        <?php foreach (UIDropdownTabStyle::cases() as $style): ?>
            <?= UIDropdownTab::drawUIDropdownTab(
                text: $style->name,
                options: $options,
                style: $style,
                size: $size,
                theme: $tabTheme,
                id: 'ui-dropdown-tab-' . $theme . '-' . $size->name . '-' . $style->name,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Состояния, иконка, бейдж, тема меню</h3>
<div class="ui-showcase__row ui-showcase__row_dropdowns">
    <?= UIDropdownTab::drawUIDropdownTab(
        text: 'Активная',
        options: $options,
        theme: $tabTheme,
        active: true,
        id: 'ui-dropdown-tab-active-' . $theme,
    ) ?>
    <?= UIDropdownTab::drawUIDropdownTab(
        text: 'Отключённая',
        options: $options,
        theme: $tabTheme,
        disabled: true,
        id: 'ui-dropdown-tab-disabled-' . $theme,
    ) ?>
    <?= UIDropdownTab::drawUIDropdownTab(
        text: 'С иконкой и бейджем',
        icon: 'home',
        badge: '5',
        options: $options,
        theme: $tabTheme,
        id: 'ui-dropdown-tab-icon-' . $theme,
    ) ?>
    <?php foreach (UIDropdownTabMenuTheme::cases() as $menuTheme): ?>
        <?= UIDropdownTab::drawUIDropdownTab(
            text: 'Меню: ' . $menuTheme->name,
            options: $options,
            menuTheme: $menuTheme,
            theme: $tabTheme,
            id: 'ui-dropdown-tab-menu-' . $theme . '-' . $menuTheme->name,
        ) ?>
    <?php endforeach; ?>
</div>
