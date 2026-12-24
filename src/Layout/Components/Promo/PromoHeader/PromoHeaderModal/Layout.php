<?php

namespace Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderModal;

use Simflex\Core\Layout\LayoutBase;

/**
 * Содержимое окна баннера шапки (Figma: Promo/Header/modal): заголовок, текст и кнопка. Модуль для Base/BaseModal/BaseModalMain:
 * свою шапку, заливку и скругление даёт окно (передавайте результат в content). Если заголовок уже стоит в окне,
 * `$title` оставьте пустым. Без заголовка, текста и кнопки компонент ничего не выводит.
 *
 * Классы-связи с Figma: .header-modal (modal), __text (text), __title (title), __desc (desc), __button (main).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок (в макете стоит в модуле); пусто - заголовок в окне
     * @param string $text Текст предложения
     * @param string $buttonText Текст кнопки; без него или без ссылки кнопки нет
     * @param string $buttonLink Адрес кнопки
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoHeaderModal(
        string                $title = '',
        string                $text = '',
        string                $buttonText = '',
        string                $buttonLink = '',
        PromoHeaderModalTheme $theme = PromoHeaderModalTheme::Light,
        string                $className = '',
        array                 $attributes = []
    ): string {
        if (trim($title . $text) === '' && ($buttonText === '' || $buttonLink === '')) {
            return '';
        }

        return static::draw(compact('title', 'text', 'buttonText', 'buttonLink', 'className', 'attributes') + [
            'theme' => $theme->value,
        ]);
    }
}
