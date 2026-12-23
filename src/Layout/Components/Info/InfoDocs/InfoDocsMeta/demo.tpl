<?php

/**
 * Демо InfoDocsMeta: действующая и архивная версия (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsMeta\InfoDocsMetaState;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsMeta\InfoDocsMetaTheme;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsMeta\Layout as InfoDocsMeta;

?>
<?php foreach (InfoDocsMetaState::cases() as $state): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $state->name ?></h3>
    <div style="max-width: 700px">
        <?php // полоса в демо над шапкой: закреплённая легла бы поверх витрины ?>
        <?= InfoDocsMeta::drawInfoDocsMeta(
            version: '1.9',
            effective: '1 марта 2026',
            updated: '12 октября 2025',
            pdfLink: '#pdf',
            state: $state,
            archiveText: 'Актуальная версия действует с 1 марта 2026.',
            currentLink: '#current',
            progressFixed: false,
            theme: InfoDocsMetaTheme::from($theme),
        ) ?>
    </div>
<?php endforeach; ?>
