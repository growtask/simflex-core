<?php

/**
 * Демо InfoUpdate (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\Docs\InfoUpdate\InfoUpdateTheme;
use Simflex\Core\Layout\Components\Info\Docs\InfoUpdate\Layout as InfoUpdate;

?>
<div style="max-width: 700px">
    <?= InfoUpdate::drawInfoUpdate(
        title: 'Мы обновили политику конфиденциальности',
        text: 'Новая версия действует с 1 марта 2026.',
        changesLink: '#changes',
        theme: InfoUpdateTheme::from($theme),
    ) ?>
</div>
