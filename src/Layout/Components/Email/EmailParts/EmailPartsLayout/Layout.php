<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLayout;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsActions\Layout as EmailPartsActions;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsFooter\Layout as EmailPartsFooter;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHeader\Layout as EmailPartsHeader;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLegal\Layout as EmailPartsLegal;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsUnsubscribe\Layout as EmailPartsUnsubscribe;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

/**
 * Каркас письма: документ, стили для телефона и общие части вокруг содержимого в порядке макета — шапка, содержимое,
 * кнопки, подвал, отписка, юридическая строка. Набора в Figma нет: так собраны все письма страницы E-mail.
 *
 * Значения null берутся из настроек сайта (см. компоненты частей).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $content HTML содержимого: карточка или несколько блоков
     * @param string $title Заголовок документа
     * @param string $preheader Текст, который почтовая программа показывает в списке после темы
     * @param string|null $siteName Название сайта; null — настройка site_name
     * @param string|null $tagline Подпись в шапке; null — настройка email_tagline
     * @param string|null $phone Телефон; null — настройка phone
     * @param string|null $email Почта; null — настройка email
     * @param array<string, string>|null $socials Соцсети: telegram, vkontakte, whatsapp, max => адрес
     * @param list<array{text: string, href: string}>|null $links Ссылки подвала
     * @param list<array{text: string, href: string}>|null $actions Кнопки под карточкой
     * @param string $unsubscribeHref Адрес отписки
     * @param string|null $requisites Реквизиты в юридической строке; null — настройка email_requisites
     * @param int|null $year Год в юридической строке; null — текущий
     */
    public static function drawEmailPartsLayout(
        string  $content,
        string  $title = '',
        string  $preheader = '',
        bool    $hasHeader = true,
        bool    $hasActions = true,
        bool    $hasFooter = true,
        bool    $hasUnsubscribe = false,
        bool    $hasLegal = true,
        ?string $siteName = null,
        ?string $tagline = null,
        ?string $phone = null,
        ?string $email = null,
        ?array  $socials = null,
        ?array  $links = null,
        ?array  $actions = null,
        string  $unsubscribeHref = '',
        ?string $requisites = null,
        ?int    $year = null,
    ): string {
        $blocks = [
            $hasHeader ? EmailPartsHeader::drawEmailPartsHeader($siteName, $tagline) : '',
            $content,
            $hasActions ? EmailPartsActions::drawEmailPartsActions($actions) : '',
            $hasFooter ? EmailPartsFooter::drawEmailPartsFooter($phone, $email, $socials, $links) : '',
            $hasUnsubscribe ? EmailPartsUnsubscribe::drawEmailPartsUnsubscribe($siteName, $unsubscribeHref) : '',
            $hasLegal ? EmailPartsLegal::drawEmailPartsLegal($siteName, $requisites, $year) : '',
        ];

        return static::draw([
            'content' => EmailMarkup::stack($blocks, EmailStyle::GAP),
            'title' => $title,
            'preheader' => $preheader,
        ]);
    }
}
