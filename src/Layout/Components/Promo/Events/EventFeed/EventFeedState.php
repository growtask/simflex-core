<?php

namespace Simflex\Core\Layout\Components\Promo\Events\EventFeed;

/**
 * Состояние секции событий (Figma: Promo/Events/feed, свойство state): default - список, error - события не загрузились
 */
enum EventFeedState: string
{
    case Default = 'default';
    case Error = 'error';
}
