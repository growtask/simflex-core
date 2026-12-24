<?php

/**
 * Демо UILoadersSkeletonCard: с анимацией и без (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeletonCard\Layout as SkeletonCard;

$skeletonTheme = UILoadersSkeletonTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= SkeletonCard::drawUILoadersSkeletonCard($skeletonTheme) ?>
    <?= SkeletonCard::drawUILoadersSkeletonCard($skeletonTheme, animation: false) ?>
</div>
