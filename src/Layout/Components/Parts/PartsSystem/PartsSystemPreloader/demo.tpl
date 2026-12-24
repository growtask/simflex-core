<?php

/**
 * Демо Preloader: с логотипом и без (витрина Layout\LayoutShowcase).
 * Прелоадер выведен в рамке (inline), на странице он закрывает весь экран
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemPreloader\Layout as Preloader;
use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemPreloader\PartsSystemPreloaderTheme;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\PartsBrandLogoTheme;

$preloaderTheme = PartsSystemPreloaderTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">С логотипом</h3>
<div class="ui-showcase__row" style="height: 320px">
    <?= Preloader::drawPartsSystemPreloader(
        theme: $preloaderTheme,
        logoHtml: PartsBrandLogo::drawPartsBrandLogo(name: 'Мой сайт', theme: PartsBrandLogoTheme::from($theme)),
        inline: true,
    ) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Только лоадер</h3>
<div class="ui-showcase__row" style="height: 240px">
    <?= Preloader::drawPartsSystemPreloader(theme: $preloaderTheme, inline: true) ?>
</div>
