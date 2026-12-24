<?php

namespace Simflex\Core\Layout\Components\Base\BaseSeo\BaseSeoMain;

enum BaseSeoMainState: string
{
    /** Весь текст */
    case Expanded = 'expanded';
    /** Текст обрезан после трёх строк, видна ссылка «Читать далее» */
    case Collapsed = 'collapsed';
}
