<?php

/**
 * Демо LoaderIcon: все размеры × стили (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\Layout as LoaderIcon;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;

$loaderTheme = UILoadersMainTheme::from($theme);

?>
<?php foreach (UILoadersMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILoadersMainSize::cases() as $size): ?>
            <?= LoaderIcon::drawUILoadersMain($size, $style, $loaderTheme, label: $size->name) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Без анимации (animation: false)</h3>
<div class="ui-showcase__row">
    <?php foreach (UILoadersMainSize::cases() as $size): ?>
        <?= LoaderIcon::drawUILoadersMain($size, UILoadersMainStyle::Primary, $loaderTheme, label: $size->name, animation: false) ?>
    <?php endforeach; ?>
</div>
