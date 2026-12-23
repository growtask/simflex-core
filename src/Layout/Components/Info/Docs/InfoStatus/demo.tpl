<?php

/**
 * Демо InfoStatus: пустой список и ошибка загрузки (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\Docs\InfoStatus\InfoStatusStyle;
use Simflex\Core\Layout\Components\Info\Docs\InfoStatus\InfoStatusTheme;
use Simflex\Core\Layout\Components\Info\Docs\InfoStatus\Layout as InfoStatus;

?>
<?php foreach (InfoStatusStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?= InfoStatus::drawInfoStatus(style: $style, theme: InfoStatusTheme::from($theme)) ?>
<?php endforeach; ?>
