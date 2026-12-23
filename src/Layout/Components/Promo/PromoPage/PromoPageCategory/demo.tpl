<?php

/**
 * Демо PromoPageCategory: низкий слайдер категории (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageCategory\Layout as PromoPageCategory;
use Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageCategory\PromoPageCategoryTheme;

$slides = [];
foreach ([1, 2, 3] as $i) {
    $slides[] = ['title' => 'Кухни на заказ', 'image' => '/placeholder.jpg', 'text' => 'Скидка на фасады до конца месяца', 'buttonText' => 'Подробнее', 'buttonLink' => '#'];
}

?>
<div class="ui-showcase__row">
    <?= PromoPageCategory::drawPromoPageCategory(slides: $slides, autoplay: false, theme: PromoPageCategoryTheme::from($theme)) ?>
</div>
