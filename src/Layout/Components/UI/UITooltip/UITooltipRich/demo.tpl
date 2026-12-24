<?php

/**
 * Демо UITooltipRich: положение × сторона, с иконкой и без действия (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainSide;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipRich\Layout as UITooltipRich;

$tooltipTheme = UITooltipMainTheme::from($theme);
$buttonTheme = UIButtonsMainTheme::from($theme);

?>
<?php foreach (UITooltipMainPosition::cases() as $position): ?>
    <div class="ui-showcase__row ui-showcase__row_tooltips">
        <?php foreach (UITooltipMainSide::cases() as $side): ?>
            <?= UITooltipRich::drawUITooltipRich(
                Button::drawUIButtonsMain(
                    text: $position->name . ', ' . $side->name,
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Small,
                    theme: $buttonTheme,
                ),
                title: 'Заголовок',
                text: 'Короткое пояснение, которое переносится на несколько строк',
                actionText: 'Подробнее',
                actionLink: '#rich',
                icon: $side === UITooltipMainSide::Center ? 'notify-info' : '',
                position: $position,
                side: $side,
                theme: $tooltipTheme,
            ) ?>
        <?php endforeach; ?>
        <?= UITooltipRich::drawUITooltipRich(
            Button::drawUIButtonsMain(text: 'Без действия', style: UIButtonsMainStyle::Secondary, size: UIButtonsMainSize::Small, theme: $buttonTheme),
            title: 'Только заголовок и текст',
            text: 'Действие необязательно',
            position: $position,
            theme: $tooltipTheme,
        ) ?>
    </div>
<?php endforeach; ?>
