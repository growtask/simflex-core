<?php

/**
 * Демо UILoadersRing: значение × размер, без числа, успех и ошибка (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersRing\Layout as Ring;

$progressTheme = UILoadersProgressTheme::from($theme);

?>
<?php foreach (UILoadersProgressSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach ([0, 25, 50, 75, 100] as $value): ?>
            <?= Ring::drawUILoadersRing($value, size: $size, theme: $progressTheme) ?>
        <?php endforeach; ?>
        <?= Ring::drawUILoadersRing(60, showValue: false, size: $size, style: UILoadersProgressStyle::Success, theme: $progressTheme) ?>
        <?= Ring::drawUILoadersRing(30, size: $size, style: UILoadersProgressStyle::Error, theme: $progressTheme) ?>
    </div>
<?php endforeach; ?>
