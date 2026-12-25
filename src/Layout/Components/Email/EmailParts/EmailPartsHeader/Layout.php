<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHeader;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Шапка письма (Figma: E-mail/header): логотип со ссылкой на сайт и подпись. Логотип — PNG: SVG почтовые программы не
 * показывают; свой логотип сайт кладёт в public/assets/<тема>/images/email/logo.png (240×64)
 */
class Layout extends LayoutBase
{
    /**
     * @param string|null $siteName Название сайта — alt логотипа; null — настройка site_name
     * @param string|null $tagline Подпись справа; null — настройка email_tagline, пустая не выводится
     * @param string $logoSrc Адрес логотипа; пусто — images/email/logo.png сайта или ядра
     * @param string $href Адрес ссылки логотипа
     */
    public static function drawEmailPartsHeader(
        ?string $siteName = null,
        ?string $tagline = null,
        string  $logoSrc = '',
        string  $href = '/',
    ): string {
        return static::draw([
            'siteName' => $siteName ?? EmailStyle::getSetting('site_name'),
            'tagline' => $tagline ?? EmailStyle::getSetting('email_tagline'),
            'logoSrc' => $logoSrc !== '' ? EmailStyle::getUrl($logoSrc) : EmailStyle::getImage('logo'),
            'href' => EmailStyle::getUrl($href),
        ]);
    }
}
