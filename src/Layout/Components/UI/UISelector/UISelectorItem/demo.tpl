<?php

/**
 * Демо UISelectorItem: стиль × размер × состояние (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UISelector\UISelectorItem\Layout as UISelectorItem;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainSize;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainStyle;
use Simflex\Core\Layout\Components\UI\UISelector\UISelectorMain\UISelectorMainTheme;

$selectorTheme = UISelectorMainTheme::from($theme);

?>
<?php foreach (UISelectorMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?php foreach (UISelectorMainSize::cases() as $size): ?>
        <div class="ui-showcase__row">
            <?= UISelectorItem::drawUISelectorItem('Месяц', style: $style, size: $size, theme: $selectorTheme) ?>
            <?= UISelectorItem::drawUISelectorItem('Месяц', active: true, style: $style, size: $size, theme: $selectorTheme) ?>
            <?= UISelectorItem::drawUISelectorItem('Список', icon: 'plus', badge: '3', style: $style, size: $size, theme: $selectorTheme) ?>
            <?= UISelectorItem::drawUISelectorItem('Недоступно', disabled: true, style: $style, size: $size, theme: $selectorTheme) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
