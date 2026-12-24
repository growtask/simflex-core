<?php

/**
 * Демо UIScrollbarArrow: направление × размер (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainSize;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainTheme;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarArrow\Layout as UIScrollbarArrow;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarArrow\UIScrollbarArrowStyle;

$scrollbarTheme = UIScrollbarMainTheme::from($theme);

?>
<?php foreach (UIScrollbarMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIScrollbarArrowStyle::cases() as $style): ?>
            <?= UIScrollbarArrow::drawUIScrollbarArrow($style, $size, $scrollbarTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
