<?php

/**
 * Демо UILoadersSteps: число шагов × размер (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSteps\Layout as Steps;

$progressTheme = UILoadersProgressTheme::from($theme);

?>
<?php foreach (UILoadersProgressSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach ([3, 4, 5] as $total): ?>
            <?= Steps::drawUILoadersSteps($total, 2, true, $size, $progressTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
