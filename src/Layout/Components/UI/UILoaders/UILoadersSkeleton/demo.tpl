<?php

/**
 * Демо UILoadersSkeleton: форма × размер, без анимации (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\Layout as Skeleton;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonShape;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonTheme;

$skeletonTheme = UILoadersSkeletonTheme::from($theme);

?>
<?php foreach (UILoadersSkeletonShape::cases() as $shape): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $shape->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILoadersSkeletonSize::cases() as $size): ?>
            <?= Skeleton::drawUILoadersSkeleton($shape, $size, $skeletonTheme) ?>
            <?= Skeleton::drawUILoadersSkeleton($shape, $size, $skeletonTheme, animation: false) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
