<?php

/**
 * Демо UISwitchesSort: направление × стиль (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSort\Layout as Sort;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonStyle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSort\UISwitchesSortDirection;

$sortTheme = UISwitchesSortButtonTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?php foreach (UISwitchesSortDirection::cases() as $direction): ?>
        <?php foreach (UISwitchesSortButtonStyle::cases() as $style): ?>
            <?= Sort::drawUISwitchesSort('Название', '#asc', '#desc', $direction, $style, $sortTheme) ?>
        <?php endforeach; ?>
    <?php endforeach; ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Сортировка на месте (кнопки без ссылок): индикатор переезжает к выбранной стрелке</h3>
<div class="ui-showcase__row">
    <?php foreach (UISwitchesSortButtonStyle::cases() as $style): ?>
        <?= Sort::drawUISwitchesSort('Цена', '', '', UISwitchesSortDirection::Ascending, $style, $sortTheme) ?>
    <?php endforeach; ?>
</div>
