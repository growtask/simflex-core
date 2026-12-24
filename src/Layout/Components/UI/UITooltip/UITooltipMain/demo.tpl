<?php

/**
 * Демо UITooltipMain: положение × сторона × стиль (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\Layout as Tooltip;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainSide;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainStyle;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;

$tooltipTheme = UITooltipMainTheme::from($theme);
$buttonTheme = UIButtonsMainTheme::from($theme);
$text = 'Подсказка: тултип стоит с противоположной стороны от стрелки';

?>
<?php foreach (UITooltipMainPosition::cases() as $position): ?>
    <h3 class="ui-showcase__subtitle ui-m">Положение: <?= $position->name ?></h3>
    <div class="ui-showcase__row ui-showcase__row_tooltips">
        <?php foreach (UITooltipMainSide::cases() as $side): ?>
            <?php foreach (UITooltipMainStyle::cases() as $style): ?>
                <?= Tooltip::drawUITooltipMain(
                    Button::drawUIButtonsMain(
                        text: $side->name . ', ' . $style->name,
                        style: UIButtonsMainStyle::Secondary,
                        size: UIButtonsMainSize::Small,
                        theme: $buttonTheme,
                    ),
                    $text,
                    position: $position,
                    side: $side,
                    style: $style,
                    theme: $tooltipTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
