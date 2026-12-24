<?php

namespace Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsList;

use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoSystem;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\Layout as PartsPaymentsLogo;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoStyle;
use Simflex\Core\Layout\LayoutBase;

/**
 * Ряд знаков (Figma, блок Payment): знаки с зазором 20, переносятся на новую строку. Знаки без файла пропускаются,
 * без знаков ничего не выводится
 */
class Layout extends LayoutBase
{
    /**
     * @param list<PartsPaymentsLogoSystem> $systems Какие знаки показать и в каком порядке; пусто - все
     * @param string $label Название списка для скринридера
     * @param array<string,mixed> $attributes Атрибуты списка
     */
    public static function drawPartsPaymentsList(
        array $systems = [],
        PartsPaymentsLogoStyle $style = PartsPaymentsLogoStyle::Color,
        string $label = 'Способы оплаты',
        string $className = '',
        array $attributes = []
    ): string {
        $items = [];
        foreach ($systems ?: PartsPaymentsLogoSystem::cases() as $system) {
            $logo = PartsPaymentsLogo::drawPartsPaymentsLogo($system, $style);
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
