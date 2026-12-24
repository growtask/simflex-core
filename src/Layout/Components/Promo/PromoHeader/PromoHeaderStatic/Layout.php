<?php

namespace Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderStatic;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Баннер над шапкой без движения (Figma: Promo/Header/static): текст, кнопка и закрытие. Закрытие запоминается в браузере
 * (localStorage, ключ simflex:header-banner): пока текст, текст кнопки и ссылка не изменились, строка не показывается.
 * Без текста компонент ничего не выводит. На tablet и mobile кнопки нет (как в макете).
 *
 * Классы-связи с Figma: .header-static (static), __text (title), __buttons (buttons), __button (main), __close (alt).
 * Закрытие обрабатывает script.js по атрибутам data-header-banner и data-header-banner-close; их же используют
 * PromoHeaderTimer и другие баннеры шапки.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $className Дополнительные CSS-классы
     * @param string $text Текст предложения; если пуст, строка не выводится
     * @param string $buttonText Текст кнопки; без него или без ссылки кнопки нет
     * @param string $buttonLink Адрес кнопки
     * @param string $label Доступное имя региона
     * @param string $closeLabel Доступное имя кнопки закрытия
     * @param bool $remember Запоминать закрытие в браузере; false - строка закрывается до перезагрузки (витрина)
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты региона
     */
    public static function drawPromoHeaderStatic(
        string                 $className = '',
        string                 $text = '',
        string                 $buttonText = '',
        string                 $buttonLink = '',
        string                 $label = 'Спецпредложение',
        string                 $closeLabel = 'Закрыть',
        PromoHeaderStaticTheme $theme = PromoHeaderStaticTheme::Light,
        bool                   $remember = true,
        array                  $attributes = []
    ): string {
        if (trim($text) === '') {
            return '';
        }

        return static::draw(
            compact(
                'className',
                'remember',
                'text',
                'buttonText',
                'buttonLink',
                'label',
                'closeLabel',
                'attributes'
            ) + [
                'key' => static::getKey($text, $buttonText, $buttonLink),
                'theme' => $theme->value,
                'buttonStyle' => UIButtonsMainStyle::Gray,
                'closeTheme' => UIButtonsMainTheme::Dark,
            ]
        );
    }

    /**
     * Ключ предложения: меняется вместе с содержимым, поэтому новое предложение показывается снова
     */
    public static function getKey(string $text, string $buttonText = '', string $buttonLink = ''): string
    {
        return substr(md5($text . '|' . $buttonText . '|' . $buttonLink), 0, 10);
    }
}
