<?php

/**
 * Демо Selector: стиль × размер, ширина fill, иконки и бейдж, отключённый сегмент (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\Layout as Selector;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainSize;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainStyle;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainTheme;

$selectorTheme = UISelectorMainTheme::from($theme);
$items = [['text' => 'День'], ['text' => 'Неделя'], ['text' => 'Месяц']];
$rich = [
    ['text' => 'Все', 'icon' => 'check', 'badge' => '-20%'],
    ['text' => 'Новые', 'icon' => 'check'],
    ['text' => 'Скоро', 'icon' => 'check', 'disabled' => true],
];

?>
<?php foreach (UISelectorMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?php foreach (UISelectorMainSize::cases() as $size): ?>
        <div class="ui-showcase__row">
            <?= Selector::drawUISelectorMain($items, $style, $size, $selectorTheme) ?>
            <?= Selector::drawUISelectorMain($rich, $style, $size, $selectorTheme) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Ширина fill</h3>
<div class="ui-showcase__field">
    <?= Selector::drawUISelectorMain($items, UISelectorMainStyle::Primary, UISelectorMainSize::Small, $selectorTheme, fill: true) ?>
</div>
