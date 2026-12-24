<?php

/**
 * Демо UIRangeDot: ручка на треке, с подсказкой и без, недоступная (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIRange\UIRangeDot\Layout as UIRangeDot;
use Simflex\Core\Layout\Components\UI\UIRange\UIRangeMain\UIRangeMainTheme;

$rangeTheme = UIRangeMainTheme::from($theme);

?>
<div class="ui-showcase__row">
    <span class="ui-showcase__field"><?= UIRangeDot::drawUIRangeDot(30, theme: $rangeTheme) ?></span>
    <span class="ui-showcase__field"><?= UIRangeDot::drawUIRangeDot(60, tooltip: false, theme: $rangeTheme) ?></span>
    <span class="ui-showcase__field"><?= UIRangeDot::drawUIRangeDot(80, disabled: true, theme: $rangeTheme) ?></span>
</div>
