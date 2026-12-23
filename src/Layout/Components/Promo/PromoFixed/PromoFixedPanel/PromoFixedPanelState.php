<?php

namespace Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedPanel;

/**
 * Состояние закреплённой панели (Figma: Promo/Fixed/fixed, свойство state): closed - кнопка со счётчиком,
 * open - открытая панель с событиями, empty - событий нет, loading - загрузка, error - не удалось загрузить.
 * Состояние - то, что сервер выводит при загрузке страницы; открывает и закрывает панель script.js
 */
enum PromoFixedPanelState: string
{
    case Closed = 'closed';
    case Open = 'open';
    case Empty = 'empty';
    case Loading = 'loading';
    case Error = 'error';
}
