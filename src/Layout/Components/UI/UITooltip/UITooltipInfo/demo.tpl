<?php

/**
 * Демо UITooltipInfo: иконка «i» во всех положениях (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipInfo\Layout as UITooltipInfo;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;

$tooltipTheme = UITooltipMainTheme::from($theme);

?>
<div class="ui-showcase__row ui-showcase__row_tooltips">
    <?php foreach (UITooltipMainPosition::cases() as $position): ?>
        <?= UITooltipInfo::drawUITooltipInfo('Короткое пояснение термина', $tooltipTheme, $position) ?>
    <?php endforeach; ?>
</div>
