<?php

namespace Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain;

enum UIScrollbarMainStyle: string
{
    /** Дорожка и ползунок; полоса занимает место рядом с содержимым */
    case Classic = 'classic';
    /** Тонкий ползунок без дорожки поверх содержимого */
    case Overlay = 'overlay';
}
