<?php

/**
 * Демо PartsBrandMadeBy: отметка движка «Powered by» и со своей подписью (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandMadeBy\Layout as PartsBrandMadeBy;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandMadeBy\PartsBrandMadeByTheme;

$madeTheme = PartsBrandMadeByTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">Powered by</h3>
<div class="ui-showcase__row">
    <?= PartsBrandMadeBy::drawPartsBrandMadeBy(theme: $madeTheme, name: 'Симфлекс', href: 'https://example.com') ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Своя подпись</h3>
<div class="ui-showcase__row">
    <?= PartsBrandMadeBy::drawPartsBrandMadeBy(theme: $madeTheme, caption: 'Работает на', name: 'Симфлекс', href: 'https://example.com') ?>
</div>
