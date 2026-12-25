<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsCode;

use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка с кодом (Figma: E-mail/code): заголовок, текст и крупный код — вход, новый контакт, промокод. Код выделяется
 * и копируется целиком, длинный переносится
 */
class Layout extends LayoutBase
{
    /**
     * @param string $note Текст под кодом (в макете его нет)
     */
    public static function drawEmailPartsCode(string $title, string $text, string $code, string $note = ''): string
    {
        return static::draw(compact('title', 'text', 'code', 'note'));
    }
}
