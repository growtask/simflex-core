<?php

namespace Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoList;

/** Вид списка (Figma style): desktop — выпадает поверх, с подложкой; mobile — в потоке */
enum BaseGeoListStyle: string
{
    case Desktop = 'desktop';
    case Mobile = 'mobile';
}
