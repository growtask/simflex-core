<?php

/**
 * Демо PageCategory: низкий слайдер категории (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Page\PageCategory\Layout as PageCategory;
use Simflex\Core\Layout\Components\Promo\Page\PageCategory\PageCategoryTheme;

$slides = [];
foreach ([1, 2, 3] as $i) {
    $slides[] = ['title' => 'Кухни на заказ', 'image' => '/placeholder.jpg', 'text' => 'Скидка на фасады до конца месяца', 'buttonText' => 'Подробнее', 'buttonLink' => '#'];
}

?>
<div class="ui-showcase__row">
    <?= PageCategory::drawPageCategory(slides: $slides, autoplay: false, theme: PageCategoryTheme::from($theme)) ?>
</div>
