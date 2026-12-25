<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsThumb;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Миниатюра товара 104×104 (Figma: E-mail/thumb) с количеством в углу. Это <img>, а не фон: фоновые картинки Outlook не
 * показывает. Количество лежит поверх в блоке нулевой высоты (position: absolute Gmail вырезает), в Outlook — под картинкой
 */
class Layout extends LayoutBase
{
    /** Сторона миниатюры, px */
    public const int SIZE = 104;

    /**
     * @param string $name Название товара — alt картинки
     * @param string $image Адрес картинки; пусто — заглушка
     * @param int $qty Количество; 0 — без бейджа
     * @param string $href Адрес товара; пусто — без ссылки
     */
    public static function drawEmailPartsThumb(string $name, string $image = '', int $qty = 0, string $href = ''): string
    {
        return static::draw([
            'name' => $name,
            'image' => $image !== '' ? EmailStyle::getUrl($image) : EmailStyle::getImage('placeholder'),
            'qty' => $qty,
            'href' => EmailStyle::getUrl($href),
        ]);
    }
}
