<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsUnsubscribe;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Строка отписки в рекламных письмах (Figma: E-mail/unsubscribe): почему письмо пришло и ссылка на отписку
 */
class Layout extends LayoutBase
{
    /**
     * @param string|null $siteName Название магазина; null — настройка site_name
     * @param string $href Адрес отписки или настройки рассылки; без адреса предложение отписаться не выводится
     */
    public static function drawEmailPartsUnsubscribe(?string $siteName = null, string $href = ''): string
    {
        return static::draw([
            'siteName' => $siteName ?? EmailStyle::getSetting('site_name'),
            'href' => EmailStyle::getUrl($href),
        ]);
    }
}
