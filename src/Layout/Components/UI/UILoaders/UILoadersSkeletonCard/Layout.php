<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeletonCard;

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\Layout as Skeleton;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonShape;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка-заглушка (Figma Loaders/skeleton-card): аватар, две строки и картинка из UILoadersSkeleton; скрыта от скринридера (aria-hidden)
 */
class Layout extends LayoutBase
{
    /** Карточка-заглушка: аватар, две строки и картинка */
    public static function drawUILoadersSkeletonCard(
        UILoadersSkeletonTheme $theme = UILoadersSkeletonTheme::Light,
        bool          $animation = true,
        string        $className = '',
    ): string {
        $block = static fn(UILoadersSkeletonShape $shape, UILoadersSkeletonSize $size, string $width = '') => Skeleton::drawUILoadersSkeleton(
            $shape,
            $size,
            $theme,
            $animation,
            $width
        );

        return static::draw([
            'theme' => $theme->value,
            'className' => $className,
            'avatar' => $block(UILoadersSkeletonShape::Circle, UILoadersSkeletonSize::Medium),
            'title' => $block(UILoadersSkeletonShape::Text, UILoadersSkeletonSize::Medium, '60%'),
            'line' => $block(UILoadersSkeletonShape::Text, UILoadersSkeletonSize::Small, '40%'),
            'image' => $block(UILoadersSkeletonShape::Rect, UILoadersSkeletonSize::Large, '100%'),
        ]);
    }
}
