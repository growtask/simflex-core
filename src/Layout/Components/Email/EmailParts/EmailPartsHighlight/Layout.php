<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHighlight;

use Simflex\Core\Layout\LayoutBase;

/**
 * Выделенное значение в карточке письма (Figma: E-mail/highlight): баллы, срок оплаты, трек-номер, сумма возврата
 */
class Layout extends LayoutBase
{
    /**
     * @param string $value Значение; пустое — блок не выводится
     */
    public static function drawEmailPartsHighlight(string $label, string $value): string
    {
        return $value === '' ? '' : static::draw(compact('label', 'value'));
    }
}
