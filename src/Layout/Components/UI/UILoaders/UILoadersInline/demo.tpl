<?php

/**
 * Демо UILoadersInline: размеры (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersInline\Layout as UILoadersInline;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersInline\UILoadersInlineSize;

$loaderTheme = UILoadersMainTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?php foreach (UILoadersInlineSize::cases() as $size): ?>
        <?= UILoadersInline::drawUILoadersInline('Загрузка: ' . $size->name, $size, $loaderTheme) ?>
    <?php endforeach; ?>
</div>
