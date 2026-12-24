<?php

/**
 * Демо PartsBrandLogo: статичный логотип по умолчанию и со своим знаком (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\PartsBrandLogoTheme;

$logoTheme = PartsBrandLogoTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">Знак по умолчанию</h3>
<div class="ui-showcase__row">
    <?= PartsBrandLogo::drawPartsBrandLogo(theme: $logoTheme, name: 'Simflex') ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Свой знак, ссылка не на главную</h3>
<div class="ui-showcase__row">
    <?= PartsBrandLogo::drawPartsBrandLogo(
        theme: $logoTheme,
        name: 'Мой сайт',
        href: '/about',
        src: asset('images/brand/made-by' . ($theme === 'dark' ? '-dark' : '') . '.svg'),
    ) ?>
</div>
