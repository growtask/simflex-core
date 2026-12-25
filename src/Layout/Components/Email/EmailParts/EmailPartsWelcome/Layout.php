<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome;

use Simflex\Core\Layout\LayoutBase;

/**
 * Текстовая карточка письма (Figma: E-mail/welcome, bonus-credited, bonus-expire): заголовок, текст, список,
 * примечание и кнопка. Пустые части не выводятся
 */
class Layout extends LayoutBase
{
    /**
     * @param list<string> $list Пункты списка
     * @param string $note Текст после списка
     */
    public static function drawEmailPartsWelcome(
        string $title,
        string $text = '',
        array  $list = [],
        string $note = '',
        string $buttonText = '',
        string $buttonHref = '',
    ): string {
        return static::draw(compact('title', 'text', 'list', 'note', 'buttonText', 'buttonHref'));
    }
}
