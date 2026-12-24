<?php

namespace Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta;

use Simflex\Core\Layout\LayoutBase;

/**
 * Строка с действием (Figma: Promo/Fixed/cta): маркер с иконкой, текст и стрелка. Короткий путь к полезному делу под
 * событиями: прайс-лист, контакт, подписка. С адресом выводится ссылка, без него - кнопка (действие делает код сайта,
 * например `data-modal` в attributes). Состояния static, hover и press - CSS (цвета как у UITabs/UITabsMain filled).
 * Без текста компонент ничего не выводит.
 *
 * Классы-связи с Figma: .fixed-cta (cta), __marker (marker), __icon (icon), __text (текст), __arrow (arrow).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $text Текст строки (одна строка)
     * @param string $link Адрес; пусто - кнопка
     * @param string $icon Иконка маркера (спрайт сайта)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты ссылки или кнопки
     */
    public static function drawPromoFixedCta(
        string             $text = '',
        string             $link = '',
        string             $icon = 'scroll-text',
        PromoFixedCtaTheme $theme = PromoFixedCtaTheme::Light,
        string             $className = '',
        array              $attributes = []
    ): string {
        if (trim($text) === '') {
            return '';
        }

        return static::draw(compact('text', 'link', 'icon', 'className', 'attributes') + ['theme' => $theme->value]);
    }
}
