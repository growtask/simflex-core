<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Кнопка письма: ссылка в ячейке с фоном (Outlook рисует фон только у ячейки). Отдельного набора в Figma нет, вид — как у
 * кнопок писем: 48 px, скругление 12. UIButtonsMain в письме не работает: её стили — внешний CSS с переменными
 */
class Layout extends LayoutBase
{
    /**
     * @param string $text Текст; без текста или адреса кнопка не выводится
     * @param string $href Адрес; путь сайта становится абсолютным
     * @param bool $isWide На всю ширину родителя
     */
    public static function drawEmailPartsButton(
        string                $text,
        string                $href,
        EmailPartsButtonStyle $style = EmailPartsButtonStyle::Primary,
        bool                  $isWide = false,
    ): string {
        if ($text === '' || $href === '') {
            return '';
        }

        return static::draw([
            'text' => $text,
            'href' => EmailStyle::getUrl($href),
            'style' => $style,
            'isWide' => $isWide,
        ]);
    }
}
