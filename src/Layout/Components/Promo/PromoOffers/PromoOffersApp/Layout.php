<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersApp;

use Simflex\Core\Layout\LayoutBase;

/**
 * Баннер установки приложения (Figma: Promo/Offers/app): `Bar` - полоса 414 на телефоне (значок, название, строка
 * «Бесплатно · рейтинг 4,8», «Установить», крестик), `Card` - карточка 364 для компьютера: значок, название и
 * описание, QR-код с подписью и кнопка. Ссылка в магазин и проверка платформы - код сайта (`installLink`, выбор вида при
 * показе). Закрытие запоминается в `localStorage` (ключ `simflex:offer-app`, `remember`); QR-код передаётся картинкой
 * (`qr`), без неё выводится заглушка. Без названия ничего не выводится.
 *
 * Классы-связи с Figma: .offer-app (app), __icon (app-icon), __text (text), __title, __sub / __desc, __install,
 * __close (close), __qr (qr), __qr-code (qr-code), __qr-text.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Название приложения
     * @param string $sub Bar: строка под названием («Бесплатно · рейтинг 4,8»); Card: описание
     * @param string $qr Card: картинка QR-кода; пусто - заглушка
     * @param string $qrText Card: подпись у QR-кода
     * @param string $installText Подпись кнопки
     * @param string $installLink Адрес установки (магазин); пусто - кнопка
     * @param string $iconSrc Значок приложения (SVG или PNG); пусто - иконка смартфона
     * @param string $closeLabel Доступное имя крестика
     * @param bool $remember Запоминать закрытие в браузере
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersApp(
        string              $title = '',
        string              $sub = '',
        PromoOffersAppStyle $style = PromoOffersAppStyle::Bar,
        string              $qr = '',
        string              $qrText = 'Наведите камеру на код, чтобы установить',
        string              $installText = 'Установить',
        string              $installLink = '',
        string              $iconSrc = '',
        string              $closeLabel = 'Закрыть',
        bool                $remember = true,
        PromoOffersAppTheme $theme = PromoOffersAppTheme::Light,
        string              $className = '',
        array               $attributes = []
    ): string {
        if (trim($title) === '') {
            return '';
        }

        return static::draw(compact(
            'title',
            'sub',
            'qr',
            'qrText',
            'installText',
            'installLink',
            'iconSrc',
            'closeLabel',
            'remember',
            'className',
            'attributes'
        ) + [
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
