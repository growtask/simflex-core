<?php

namespace Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTicker;

use Simflex\Core\Layout\LayoutBase;

/**
 * Баннер над шапкой с бегущей строкой (Figma: Promo/Header/ticker): короткие предложения через точку, строка идёт
 * по кругу справа налево. Движение только в CSS: останавливается при наведении и фокусе внутри, при
 * prefers-reduced-motion строка стоит. Для скринридера пункты выводятся один раз, повтор для бесшовного круга
 * скрыт (aria-hidden, inert). Пункт - строка или массив ['text' => ..., 'link' => ...] (со ссылкой выводится PromoHeaderLink).
 * Без пунктов компонент ничего не выводит.
 *
 * Классы-связи с Figma: .header-ticker (ticker), __list/__item (content/text), __item::after (Ellipse), PromoHeaderLink (link).
 */
class Layout extends LayoutBase
{
    /** Сколько пунктов минимум в одном круге: чтобы строка перекрывала ширину экрана без разрыва */
    private const MIN_ITEMS = 16;

    /**
     * @param array<int,string|array{text?:string,link?:string}> $items Пункты строки
     * @param string $label Доступное имя региона
     * @param int $duration Время одного круга, секунд (скорость почти не зависит от числа пунктов)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты региона
     */
    public static function drawPromoHeaderTicker(
        array                  $items = [],
        string                 $label = 'Спецпредложения',
        int                    $duration = 40,
        PromoHeaderTickerTheme $theme = PromoHeaderTickerTheme::Light,
        string                 $className = '',
        array                  $attributes = []
    ): string {
        $items = array_values(array_filter(array_map(
            static fn($item) => is_array($item)
                ? ['text' => trim((string)($item['text'] ?? '')), 'link' => (string)($item['link'] ?? '')]
                : ['text' => trim((string)$item), 'link' => ''],
            $items
        ), static fn(array $item) => $item['text'] !== ''));
        if (!$items) {
            return '';
        }

        // Круг из повторов набора пунктов: чем меньше пунктов, тем больше повторов
        $repeat = (int)ceil(self::MIN_ITEMS / count($items));

        return static::draw(compact('items', 'label', 'className', 'attributes') + [
            'repeat' => $repeat,
            'duration' => max(5, $duration),
            'theme' => $theme->value,
        ]);
    }
}
