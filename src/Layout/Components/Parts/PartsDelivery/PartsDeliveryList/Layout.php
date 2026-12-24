<?php

namespace Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryList;

use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoService;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\Layout as PartsDeliveryLogo;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoStyle;
use Simflex\Core\Layout\LayoutBase;

/**
 * Ряд знаков (Figma, блок Delivery): знаки с зазором 20, переносятся на новую строку. Знаки без файла пропускаются,
 * без знаков ничего не выводится
 */
class Layout extends LayoutBase
{
    /**
     * @param list<PartsDeliveryLogoService> $services Какие знаки показать и в каком порядке; пусто - все
     * @param string $label Название списка для скринридера
     * @param array<string,mixed> $attributes Атрибуты списка
     */
    public static function drawPartsDeliveryList(
        array $services = [],
        PartsDeliveryLogoStyle $style = PartsDeliveryLogoStyle::Color,
        string $label = 'Способы доставки',
        string $className = '',
        array $attributes = []
    ): string {
        $items = [];
        foreach ($services ?: PartsDeliveryLogoService::cases() as $service) {
            $logo = PartsDeliveryLogo::drawPartsDeliveryLogo($service, $style);
            if ($logo !== '') {
                $items[] = $logo;
            }
        }

        if ($items === []) {
            return '';
        }

        return static::draw([
            'items' => $items,
            'label' => $label,
            'className' => $className,
            'attributes' => $attributes,
        ]);
    }
}
