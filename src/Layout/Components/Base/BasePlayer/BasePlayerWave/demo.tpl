<?php

/**
 * Демо BasePlayerWave: стили primary и accent, размеры, проиграно 0, 40 и 100 % (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave\Layout as BasePlayerWave;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave\BasePlayerWaveSize;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave\BasePlayerWaveStyle;
use Simflex\Core\Layout\Components\Base\BasePlayer\BasePlayerWave\BasePlayerWaveTheme;

?>
<?php foreach (BasePlayerWaveStyle::cases() as $style): ?>
    <?php foreach (BasePlayerWaveSize::cases() as $size): ?>
        <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?>, <?= $size->name ?></h3>
        <div class="ui-showcase__row">
            <?php foreach ([0, 0.4, 1] as $progress): ?>
                <div style="width:320px"><?= BasePlayerWave::drawBasePlayerWave(progress: $progress, style: $style, size: $size, theme: BasePlayerWaveTheme::from($theme)) ?></div>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
