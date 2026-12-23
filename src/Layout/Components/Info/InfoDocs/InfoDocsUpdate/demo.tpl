<?php

/**
 * Демо InfoDocsUpdate (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsUpdate\InfoDocsUpdateTheme;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsUpdate\Layout as InfoDocsUpdate;

?>
<div style="max-width: 700px">
    <?= InfoDocsUpdate::drawInfoDocsUpdate(
        title: 'Мы обновили политику конфиденциальности',
        text: 'Новая версия действует с 1 марта 2026.',
        changesLink: '#changes',
        theme: InfoDocsUpdateTheme::from($theme),
    ) ?>
</div>
