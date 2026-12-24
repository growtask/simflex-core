<?php

/**
 * Демо AgeGate: окно проверки возраста с логотипом и без (витрина Layout\LayoutShowcase).
 * Окно выведено в рамке (inline), на странице оно закрывает весь экран
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemAgeGate\PartsSystemAgeGateTheme;
use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemAgeGate\Layout as AgeGate;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\PartsBrandLogoTheme;

$gateTheme = PartsSystemAgeGateTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">С логотипом</h3>
<div class="ui-showcase__row">
    <?= AgeGate::drawPartsSystemAgeGate(
        theme: $gateTheme,
        logoHtml: PartsBrandLogo::drawPartsBrandLogo(name: 'Мой сайт', theme: PartsBrandLogoTheme::from($theme)),
        inline: true,
    ) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Без логотипа, свои тексты</h3>
<div class="ui-showcase__row">
    <?= AgeGate::drawPartsSystemAgeGate(
        theme: $gateTheme,
        title: 'Вам исполнилось 21 год?',
        text: 'Сайт содержит информацию о товарах для взрослых.',
        inline: true,
    ) ?>
</div>
