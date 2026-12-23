<?php

namespace Simflex\Core\Layout\Components\Services\ServicesPrice\ServicesPriceMain;

/** Цена (Figma price type): Fixed — сумма; Special — текст вроде «По запросу» */
enum ServicesPriceMainType: string
{
    case Fixed = 'fixed';
    case Special = 'special';
}
