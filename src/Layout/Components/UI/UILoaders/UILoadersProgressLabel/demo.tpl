<?php

/**
 * Демо UILoadersProgressLabel: вид × процент × размер (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgressLabel\Layout as ProgressLabel;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgressLabel\UILoadersProgressLabelStyle;

$progressTheme = UILoadersProgressTheme::from($theme);

?>
<?php foreach ([UILoadersProgressSize::Medium, UILoadersProgressSize::Small] as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILoadersProgressLabelStyle::cases() as $labelStyle): ?>
            <?php foreach ([0, 50, 75] as $percent): ?>
                <?= ProgressLabel::drawUILoadersProgressLabel($percent, 'report.pdf', $labelStyle, $size, $progressTheme) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
