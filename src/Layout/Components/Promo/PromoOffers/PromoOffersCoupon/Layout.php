<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon;

use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка промокода (Figma: Promo/Offers/coupon): маркер «%», предложение, условия и строка с кодом. Состояния
 * default и copied - строка кода это кнопка копирования (script.js: буфер обмена, подпись «Скопировано» в `aria-live`,
 * через 2,5 с возврат; шлёт на карточку `offer-coupon:copy`), expired - код зачёркнут и не копируется. Проверка срока -
 * код сайта: передайте `PromoOffersCouponState::Expired`. Без кода ничего не выводится.
 *
 * Классы-связи с Figma: .offer-coupon (coupon), __top (top), __marker (marker), __text (text), __title, __terms,
 * __code (code), __value, __status, __icon (copy / check).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $code Промокод
     * @param string $title Предложение («−10% на первый заказ»)
     * @param string $terms Условия и срок («От 5 000 ₽ · до 31.12»)
     * @param string $copiedText Подпись после копирования
     * @param string $copyLabel Доступное имя кнопки копирования; пусто - «Скопировать код <код>»
     * @param string $icon Иконка маркера (спрайт сайта)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersCoupon(
        string                 $code = '',
        string                 $title = '',
        string                 $terms = '',
        PromoOffersCouponState $state = PromoOffersCouponState::Default,
        string                 $copiedText = 'Скопировано',
        string                 $copyLabel = '',
        string                 $icon = 'percent',
        PromoOffersCouponTheme $theme = PromoOffersCouponTheme::Light,
        string                 $className = '',
        array                  $attributes = []
    ): string {
        if (trim($code) === '') {
            return '';
        }

        return static::draw(compact('code', 'title', 'terms', 'copiedText', 'icon', 'className', 'attributes') + [
            'state' => $state->value,
            'theme' => $theme->value,
            'copyLabel' => $copyLabel !== '' ? $copyLabel : 'Скопировать код ' . $code,
        ]);
    }
}
