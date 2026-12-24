<?php

/**
 * Демо UILoadersProgress: полоса (тип × размер × стиль) (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\Layout as Progress;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress\UILoadersProgressType;

$progressTheme = UILoadersProgressTheme::from($theme);

?>
<?php foreach (UILoadersProgressStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m">Полоса: <?= $style->name ?></h3>
    <?php foreach (UILoadersProgressSize::cases() as $size): ?>
        <div class="ui-showcase__row">
            <?php foreach ([0, 25, 50, 75, 100] as $value): ?>
                <span class="ui-showcase__field">
                    <?= Progress::drawUILoadersProgress($value, UILoadersProgressType::Determinate, $size, $style, $progressTheme) ?>
                </span>
            <?php endforeach; ?>
            <span class="ui-showcase__field">
                <?= Progress::drawUILoadersProgress(type: UILoadersProgressType::Indeterminate, size: $size, style: $style, theme: $progressTheme) ?>
            </span>
            <span class="ui-showcase__field">
                <?= Progress::drawUILoadersProgress(
                    type: UILoadersProgressType::Indeterminate,
                    size: $size,
                    style: $style,
                    theme: $progressTheme,
                    animation: false,
                ) ?>
            </span>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
