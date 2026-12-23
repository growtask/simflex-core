<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersFloat;

use Simflex\Core\Layout\LayoutBase;

/**
 * Плавающие кнопки (Figma: Promo/Offers/float): чат, звонок и «наверх» в колонке на подложке в углу экрана. Переключатели
 * Figma chat, call и top - наличие адреса или включённый `top`. Чат: ссылка `chatLink` или кнопка, у которой действие
 * (открыть чат) делает код сайта через `chatAttributes`; звонок - `tel:`; «наверх» - кнопка, script.js плавно прокручивает
 * страницу (без анимации при `prefers-reduced-motion`) и показывает её после прокрутки на `showAfter` px. Закреплена
 * в правом нижнем углу, `inline: true` - в потоке страницы (витрина), кнопка «наверх» там видна всегда. Если нет ни
 * одной кнопки, ничего не выводится.
 *
 * Классы-связи с Figma: .offer-float (float), __button (chat, call, top), __button_chat, __button_call, __button_top,
 * __icon.
 */
class Layout extends LayoutBase
{
    /**
     * @param bool $chat Кнопка чата
     * @param string $chatLink Адрес чата; пусто - кнопка (поведение через `chatAttributes`)
     * @param array<string,mixed> $chatAttributes Атрибуты кнопки чата
     * @param string $chatLabel Доступное имя кнопки чата
     * @param bool $call Кнопка звонка (нужен `callLink`)
     * @param string $callLink Адрес звонка (`tel:+7...`)
     * @param string $callLabel Доступное имя кнопки звонка
     * @param bool $top Кнопка «наверх»
     * @param string $topLabel Доступное имя кнопки «наверх»
     * @param int $showAfter Прокрутка в px, после которой появляется «наверх»
     * @param bool $inline Выводить в потоке страницы, не закреплять (витрина)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersFloat(
        bool                  $chat = true,
        string                $chatLink = '',
        array                 $chatAttributes = [],
        string                $chatLabel = 'Написать в чат',
        bool                  $call = true,
        string                $callLink = '',
        string                $callLabel = 'Позвонить',
        bool                  $top = true,
        string                $topLabel = 'Наверх',
        int                   $showAfter = 400,
        PromoOffersFloatTheme $theme = PromoOffersFloatTheme::Light,
        bool                  $inline = false,
        string                $className = '',
        array                 $attributes = []
    ): string {
        $call = $call && $callLink !== '';
        if (!$chat && !$call && !$top) {
            return '';
        }

        return static::draw(compact(
            'chat',
            'chatLink',
            'chatAttributes',
            'chatLabel',
            'call',
            'callLink',
            'callLabel',
            'top',
            'topLabel',
            'showAfter',
            'inline',
            'className',
            'attributes'
        ) + ['theme' => $theme->value]);
    }
}
