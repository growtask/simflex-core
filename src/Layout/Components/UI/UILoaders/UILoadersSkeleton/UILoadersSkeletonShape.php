<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton;

/** Форма заглушки: строка текста, круг (аватар), прямоугольник (картинка) */
enum UILoadersSkeletonShape: string
{
    case Text = 'text';
    case Circle = 'circle';
    case Rect = 'rect';
}
