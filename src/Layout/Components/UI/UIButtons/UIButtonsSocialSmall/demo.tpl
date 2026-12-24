<?php

/**
 * Демо Social: размеры × стили, все соцсети (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallTheme;

$socialTheme = UIButtonsSocialSmallTheme::from($theme);

?>
<?php foreach (UIButtonsSocialSmallSize::cases() as $size): ?>
    <?php foreach (UIButtonsSocialSmallStyle::cases() as $style): ?>
        <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?>, <?= $style->name ?></h3>
        <div class="ui-showcase__row">
            <?php foreach (UIButtonsSocialSmallNetwork::cases() as $network): ?>
                <?= Social::drawUIButtonsSocialSmall(
                    network: $network,
                    href: '#' . $network->value,
                    style: $style,
                    size: $size,
                    theme: $socialTheme,
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
