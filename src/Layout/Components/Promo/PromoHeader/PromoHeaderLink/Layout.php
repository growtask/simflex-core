<?php

namespace Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderLink;

use Simflex\Core\Layout\LayoutBase;

/**
 * Текстовая ссылка внутри баннера шапки (Figma: Promo/Header/link): белый жирный текст, при наведении подчёркивание,
 * при нажатии текст и линия светлее. Состояния static, hover и press - CSS (:hover, :active). Без текста ничего не выводит.
 * Ссылка открывает страницу, а не окно: без адреса выводится span (пункт строки без перехода).
 *
 * Классы-связи с Figma: .header-link (link), __text. Классы header-link_hover и header-link_press включают вид
 * состояния без наведения (витрина).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $text Текст ссылки (короткий)
     * @param string $link Адрес; пусто - вместо ссылки span
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты ссылки
     */
    public static function drawPromoHeaderLink(
        string               $text = '',
        string               $link = '',
        PromoHeaderLinkTheme $theme = PromoHeaderLinkTheme::Light,
        string               $className = '',
        array                $attributes = []
    ): string {
        if (trim($text) === '') {
            return '';
        }

        return static::draw(compact('text', 'link', 'className', 'attributes') + ['theme' => $theme->value]);
    }
}
