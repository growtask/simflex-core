<?php

/**
 * Демо BaseSliderStepItem: полоска обычная и активная, размеры m и s (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepSize;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepTheme;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStepItem\Layout as BaseSliderStepItem;

?>
<?php foreach (BaseSliderStepSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?= BaseSliderStepItem::drawBaseSliderStepItem(size: $size, theme: BaseSliderStepTheme::from($theme)) ?>
        <?= BaseSliderStepItem::drawBaseSliderStepItem(active: true, size: $size, theme: BaseSliderStepTheme::from($theme)) ?>
    </div>
<?php endforeach; ?>
