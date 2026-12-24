<?php

/**
 * Демо ButtonIcon: стили и состояния (витрина Layout\Showcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;

?>
<div class="ui-showcase__row">
    <?php foreach (UIButtonsIconSmallStyle::cases() as $style): ?>
        <?php foreach (['close', 'copy', 'trash', 'pencil-line'] as $icon): ?>
            <?= ButtonIcon::drawUIButtonsIconSmall(
                icon: $icon,
                label: $icon,
                style: $style,
                theme: UIButtonsIconSmallTheme::from($theme),
            ) ?>
        <?php endforeach; ?>
        <?= ButtonIcon::drawUIButtonsIconSmall(
            icon: 'close',
            label: 'disabled',
            style: $style,
            theme: UIButtonsIconSmallTheme::from($theme),
            disabled: true,
        ) ?>
    <?php endforeach; ?>
</div>
