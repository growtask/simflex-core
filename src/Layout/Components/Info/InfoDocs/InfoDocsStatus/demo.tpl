<?php

/**
 * Демо InfoDocsStatus: пустой список и ошибка загрузки (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsStatus\InfoDocsStatusStyle;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsStatus\InfoDocsStatusTheme;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsStatus\Layout as InfoDocsStatus;

?>
<?php foreach (InfoDocsStatusStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?= InfoDocsStatus::drawInfoDocsStatus(style: $style, theme: InfoDocsStatusTheme::from($theme)) ?>
<?php endforeach; ?>
