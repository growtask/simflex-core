<?php

/**
 * Демо PageMain: слайдер с кнопками, без кнопок и без стрелок и шагов (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Page\PageMain\Layout as PageMain;
use Simflex\Core\Layout\Components\Promo\Page\PageMain\PageMainTheme;

$mainTheme = PageMainTheme::from($theme);
$slides = [];
foreach ([1, 2, 3] as $i) {
    $slides[] = [
        'title' => 'Скидки до 30% на весну',
        'text' => 'Успейте заказать до конца месяца',
        'image' => '/placeholder.jpg',
        'buttonText' => 'Подробнее',
        'buttonLink' => '#',
        'leftText' => 'Подробнее',
        'leftLink' => '#',
    ];
}

?>
<h3 class="ui-showcase__subtitle ui-m">Три слайда</h3>
<div class="ui-showcase__row">
    <?= PageMain::drawPageMain(slides: $slides, autoplay: false, theme: $mainTheme) ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Один слайд</h3>
<div class="ui-showcase__row">
    <?= PageMain::drawPageMain(slides: [$slides[0]], theme: $mainTheme) ?>
</div>
