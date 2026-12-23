<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersViewing;

use Simflex\Core\Layout\LayoutBase;

/**
 * Метка «Сейчас смотрят N человек» (Figma: Promo/Offers/viewing): мягкий сигнал интереса на карточке или странице
 * товара. Число приходит из данных; метка выводится, только когда оно не меньше порога `min` (по умолчанию 2, чтобы не
 * показывать «1 человек»), иначе ничего. Фраза по умолчанию согласована с числом («смотрит 21», «смотрят 12»).
 *
 * Классы-связи с Figma: .offer-viewing (viewing), __icon (icon), __text.
 */
class Layout extends LayoutBase
{
    /**
     * @param int $count Сколько человек смотрит сейчас
     * @param int $min Порог показа: при меньшем числе метка не выводится
     * @param string $text Своя фраза; `{count}` заменяется числом (например «Сейчас смотрят {count} человек»);
     *        пусто - фраза по умолчанию с согласованием глагола
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersViewing(
        int                     $count = 0,
        int                     $min = 2,
        string                  $text = '',
        PromoOffersViewingTheme $theme = PromoOffersViewingTheme::Light,
        string                  $className = '',
        array                   $attributes = []
    ): string {
        if ($count < max(1, $min)) {
            return '';
        }

        if ($text === '') {
            $verb = $count % 10 === 1 && $count % 100 !== 11 ? 'смотрит' : 'смотрят';
            $text = "Сейчас $verb {count} человек";
        }
        $label = str_replace('{count}', number_format($count, 0, '', ' '), $text);

        return static::draw(compact('label', 'className', 'attributes') + ['theme' => $theme->value]);
    }
}
