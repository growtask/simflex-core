<?php

namespace Simflex\Core\Mail;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLayout\Layout as EmailPartsLayout;

/**
 * Письма на витрине компонентов: каждое письмо — два <iframe>, 600 и 375 px. Письмо — отдельный документ со своими
 * стилями, на страницу витрины оно не вставляется
 */
final class EmailDemo
{
    /** Ширины показа, px: компьютер и телефон */
    public const array WIDTHS = [600, 375];

    /** Общие части письма (аргументы EmailPartsLayout) с данными макета вместо настроек сайта */
    public const array LAYOUT = [
        'siteName' => 'Ваш магазин',
        'tagline' => 'Интернет-магазин',
        'phone' => '+1 (555) 123-45-67',
        'email' => 'INFO@YOURSTORE.COM',
        'socials' => ['telegram' => '#', 'vkontakte' => '#', 'whatsapp' => '#', 'max' => '#'],
        'links' => [
            ['text' => 'О нас', 'href' => '#'],
            ['text' => 'О производстве', 'href' => '#'],
            ['text' => 'Медиацентр', 'href' => '#'],
            ['text' => 'Доставка и оплата', 'href' => '#'],
            ['text' => 'FAQ', 'href' => '#'],
            ['text' => 'Контакты', 'href' => '#'],
        ],
        'actions' => [['text' => 'Мой аккаунт', 'href' => '#'], ['text' => 'Корзина', 'href' => '#']],
        'unsubscribeHref' => '#',
        'requisites' => 'Реквизиты компании и регистрационный номер.',
        'year' => 2026,
    ];

    /** Данные заказа из макета */
    public const array DELIVERY = [
        'truck' => 'Пункт выдачи, Москва',
        'pin' => 'ул. Главная, 12, Москва',
        'clock' => 'Срок доставки: 1–2 дня',
    ];
    public const string RECIPIENT = 'Алексей Иванов, +7 (495) 123-45-67';
    public const array TOTALS = ['Товары' => '19 600 ₽', 'Доставка' => 'Бесплатно', 'Скидка' => '−2 000 ₽', 'Итого' => '17 600 ₽'];

    /** Товары из макета для карточек товара и подборок */
    public const array PRODUCTS = [
        ['name' => 'Наушники X2', 'href' => '#', 'price' => '11 900 ₽', 'oldPrice' => '14 900 ₽'],
        ['name' => 'Смарт-часы S5', 'href' => '#', 'price' => '8 900 ₽'],
        ['name' => 'Колонка M3', 'href' => '#', 'price' => '5 900 ₽'],
    ];

    /**
     * Товары заказа: миниатюры с количеством 10, как в макете
     *
     * @return list<array{name: string, qty: int, href: string}>
     */
    public static function getOrderProducts(int $count = 10): array
    {
        return array_fill(0, $count, ['name' => 'Наушники X2', 'qty' => 10, 'href' => '#']);
    }

    /** Высота окна — по содержимому письма: и после загрузки картинок, и когда вкладку витрины показали позже */
    private const string FIT_HEIGHT = 'const frame = this, body = frame.contentDocument.body,'
        . ' fit = () => { if (body.offsetHeight) frame.style.height = body.offsetHeight + "px"; };'
        . ' fit(); new ResizeObserver(fit).observe(body);';

    /**
     * Готовое письмо в двух ширинах
     */
    public static function show(string $caption, string $letter): string
    {
        $html = '<figure style="margin:0 0 32px"><figcaption style="margin:0 0 8px">' . EmailStyle::escape($caption)
            . '</figcaption><div style="display:flex;flex-wrap:wrap;align-items:flex-start;gap:24px">';
        foreach (self::WIDTHS as $width) {
            // color-scheme как у письма: при другой схеме витрины браузер подложил бы под окно белый фон
            $html .= '<iframe title="' . EmailStyle::escape("$caption, $width px") . '" width="' . $width . '"'
                . ' style="color-scheme:light;border:0;height:600px;max-width:100%;border-radius:12px" srcdoc="' . EmailStyle::escape($letter) . '"'
                . ' onload="' . EmailStyle::escape(self::FIT_HEIGHT) . '"></iframe>';
        }

        return $html . '</div></figure>';
    }

    /**
     * Одна часть письма в каркасе без шапки и подвала
     */
    public static function showPart(string $caption, string $part): string
    {
        return self::show($caption, EmailPartsLayout::drawEmailPartsLayout(
            content: $part,
            title: $caption,
            hasHeader: false,
            hasActions: false,
            hasFooter: false,
            hasLegal: false,
        ));
    }
}
