<?php

namespace Simflex\Core\Layout\Components\Promo\PromoEvents\PromoEventsFeed;

/**
 * Состояние секции событий (Figma: Promo/Events/feed, свойство state): default - список, error - события не загрузились
 */
enum PromoEventsFeedState: string
{
    case Default = 'default';
    case Error = 'error';
}
