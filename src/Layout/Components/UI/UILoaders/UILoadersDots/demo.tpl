<?php

/**
 * Демо UILoadersDots: размеры × стили, с анимацией и без (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersDots\Layout as UILoadersDots;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersDots\UILoadersDotsSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;

$loaderTheme = UILoadersMainTheme::from($theme);

?>
<?php foreach (UILoadersMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILoadersDotsSize::cases() as $size): ?>
            <?= UILoadersDots::drawUILoadersDots($size, $style, $loaderTheme, label: $size->name) ?>
            <?= UILoadersDots::drawUILoadersDots($size, $style, $loaderTheme, animation: false, label: $size->name) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
