<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLegal;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Юридическая строка внизу письма (Figma: E-mail/legal): год, компания и реквизиты
 */
class Layout extends LayoutBase
{
    /**
     * @param string|null $company Компания; null — настройка company, иначе site_name
     * @param string|null $requisites Реквизиты; null — настройка email_requisites
     * @param int|null $year Год; null — текущий
     */
    public static function drawEmailPartsLegal(?string $company = null, ?string $requisites = null, ?int $year = null): string
    {
        $company ??= EmailStyle::getSetting('company') ?: EmailStyle::getSetting('site_name');
        $requisites ??= EmailStyle::getSetting('email_requisites');
        $year ??= (int)date('Y');

        return static::draw([
            'text' => trim(rtrim("© $year $company", '. ') . '. Все права защищены. ' . $requisites),
        ]);
    }
}
