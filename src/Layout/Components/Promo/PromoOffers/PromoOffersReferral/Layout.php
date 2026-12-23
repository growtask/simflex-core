<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersReferral;

use Simflex\Core\Layout\LayoutBase;

/**
 * Реферальная карточка (Figma: Promo/Offers/referral): предложение, личная ссылка с кнопкой копирования, кнопки «поделиться»
 * (почта, сообщение, ссылка) и статистика (приглашено друзей, получено баллов). В правом верхнем углу - кнопка закрытия
 * (скрывает карточку; без `closable` её нет).
 *
 * Нажатие на ссылку или иконку копирования копирует ссылку, карточка получает состояние copied (подпись «Скопировано» читает
 * скринридер) и через 2,5 с возвращается; на карточку приходит `offer-referral:copy` (detail: { link }). Кнопки «поделиться»
 * открывают `mailto:` (почта), `sms:` (сообщение) или копируют ссылку («Ссылка»); если есть `navigator.share`, кнопка
 * «сообщение» открывает системное окно. Баллы начисляет код сайта (модуль Bonuses).
 *
 * Классы-связи с Figma: .offer-referral (referral), __top (top), __marker (marker), __text, __title, __desc, __close (close),
 * __link (link), __share (share), __share-btn, __stats (stats), __stat (stat), __value, __label.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $link Личная ссылка, например `simflex.shop/r/anna24`
     * @param string $shareText Текст для письма и сообщения; `%link%` заменяется ссылкой
     * @param array{value:string|int,label:string}[] $stats Статистика: 0-2 плитки
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersReferral(
        string                   $title = '',
        string                   $text = '',
        string                   $link = '',
        array                    $stats = [],
        string                   $shareText = 'Заходи по моей ссылке и получи баллы за первый заказ: %link%',
        string                   $copiedText = 'Скопировано',
        string                   $copyLabel = 'Скопировать ссылку',
        string                   $closeLabel = 'Закрыть',
        bool                     $closable = true,
        PromoOffersReferralState $state = PromoOffersReferralState::Default,
        PromoOffersReferralStyle $style = PromoOffersReferralStyle::Desktop,
        PromoOffersReferralTheme $theme = PromoOffersReferralTheme::Light,
        string                   $className = '',
        array                    $attributes = []
    ): string {
        if (trim($title) === '' || trim($link) === '') {
            return '';
        }

        return static::draw(compact(
            'title',
            'text',
            'link',
            'stats',
            'shareText',
            'copiedText',
            'copyLabel',
            'closeLabel',
            'closable',
            'className',
            'attributes'
        ) + [
            'state' => $state->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
