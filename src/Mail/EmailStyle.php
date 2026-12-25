<?php

namespace Simflex\Core\Mail;

use Simflex\Core\Http\Assets;
use Simflex\Core\System\Container;
use Simflex\Core\System\Settings;

/**
 * Вид писем: цвета, размеры, шрифт, картинки и абсолютные адреса для компонентов Layout/Components/Email. Почтовые
 * программы не понимают CSS-переменные и внешние стили, поэтому значения собраны здесь и попадают в атрибуты style
 */
final class EmailStyle
{
    /** Ширина письма, px */
    public const int WIDTH = 600;

    /** Отступ между блоками письма, px */
    public const int GAP = 20;

    /** Arial — для программ без Inter; Outlook получает его отдельным правилом в EmailPartsLayout */
    public const string FONT = 'Inter, Arial, sans-serif';

    public const string COLOR_CARD = '#ffffff';
    public const string COLOR_DARK = '#262626';
    public const string COLOR_TEXT = '#4d4d4d';
    public const string COLOR_MUTED = '#919599';
    public const string COLOR_LIGHT = '#edf3fa';
    public const string COLOR_HIGHLIGHT = '#d2e2f7';
    public const string COLOR_PRIMARY = '#1975f7';
    public const string COLOR_LINK_ON_DARK = '#63a1f7';
    public const string COLOR_SUCCESS = '#0e8c0e';
    public const string COLOR_ERROR = '#cc2929';

    public const string RADIUS_CARD = '32px';
    public const string RADIUS_BLOCK = '16px';
    public const string RADIUS_CONTROL = '12px';

    /** Границы части письма, которая не попадает в текстовую версию (см. Mail::toText()) */
    public const string TEXT_SKIP_START = '<!--text-skip-->';
    public const string TEXT_SKIP_END = '<!--/text-skip-->';

    /**
     * Стиль текста для атрибута style
     *
     * @param string $lineHeight Межстрочный интервал с единицей
     */
    public static function text(
        int    $size = 16,
        string $color = self::COLOR_TEXT,
        int    $weight = 400,
        string $lineHeight = '24px',
    ): string {
        return 'margin:0;font-family:' . self::FONT . ";font-size:{$size}px;line-height:$lineHeight;"
            . "font-weight:$weight;color:$color;mso-line-height-rule:exactly;";
    }

    /**
     * Стиль заголовка карточки: 20 px, прописные буквы
     */
    public static function title(): string
    {
        return self::text(20, self::COLOR_DARK, 700, '20px') . 'text-transform:uppercase;';
    }

    public static function escape(mixed $value): string
    {
        return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
    }

    /**
     * Абсолютный адрес: путь сайта получает протокол и домен запроса. В консоли домена нет — путь остаётся как есть,
     * поэтому письма из cron передают готовые абсолютные адреса
     */
    public static function getUrl(string $url): string
    {
        if (!str_starts_with($url, '/') || str_starts_with($url, '//')) {
            return $url;
        }

        return self::hasHost() ? url($url) : $url;
    }

    /**
     * Абсолютный адрес картинки письма. Файл сайта public/assets/<тема>/images/email/<имя>.png заменяет картинку ядра
     *
     * @param string $name logo, placeholder, icon-truck, social-telegram и другие файлы Mail/images без расширения
     */
    public static function getImage(string $name): string
    {
        $file = 'images/email/' . $name . '.png';
        if (assetExists($file, true)) {
            return self::getUrl(asset($file, true));
        }

        return self::getUrl(Assets::publish(__DIR__ . '/images/' . $name . '.png'));
    }

    /**
     * Настройка сайта; в отличие от Settings::get() отсутствующая настройка не создаётся
     */
    public static function getSetting(string $alias): string
    {
        return (string)(Settings::getAll()[$alias] ?? '');
    }

    private static function hasHost(): bool
    {
        return Container::isSet('request') && Container::getRequest()->getHost() !== '';
    }
}
