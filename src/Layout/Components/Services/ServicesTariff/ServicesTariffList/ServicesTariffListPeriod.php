<?php

namespace Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffList;

/** Период цен при выводе (Figma period) */
enum ServicesTariffListPeriod: string
{
    case Month = 'month';
    case Year = 'year';
}
