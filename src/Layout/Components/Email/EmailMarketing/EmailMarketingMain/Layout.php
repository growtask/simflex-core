<?php

namespace Simflex\Core\Layout\Components\Email\EmailMarketing\EmailMarketingMain;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsCode\Layout as EmailPartsCode;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProductList\Layout as EmailPartsProductList;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome\Layout as EmailPartsWelcome;
use Simflex\Core\Layout\LayoutBase;

/**
 * Рассылки (Figma: E-mail/marketing): промокод за подписку, акция, приглашение друга, избранное за неделю, новинки
 * бренда. Внизу всегда строка отписки, её адрес — unsubscribeHref в $layout
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок; пусто — заголовок типа
     * @param string $text Текст; пусто — текст типа
     * @param string $href Адрес кнопки
     * @param string $code Промокод (Subscribe)
     * @param list<string> $list Условия акции (Promo)
     * @param list<array{name: string, href?: string, image?: string, price?: string, oldPrice?: string}> $products Товары
     *        подборки (WishlistDigest, NewArrivals)
     * @param array<string, mixed> $layout Аргументы EmailPartsLayout (шапка, подвал); без них — настройки сайта
     */
    public static function drawEmailMarketingMain(
        EmailMarketingMainType $type,
        string                 $title = '',
        string                 $text = '',
        string                 $href = '',
        string                 $code = '',
        array                  $list = [],
        array                  $products = [],
        array                  $layout = [],
    ): string {
        [$defaultTitle, $defaultText, $note, $buttonText] = match ($type) {
            EmailMarketingMainType::Subscribe => ['Ваш промокод', 'Спасибо за подписку! Используйте промокод на первый заказ.', '', ''],
            EmailMarketingMainType::Promo => ['Распродажа', '', 'Цены действуют, пока товар есть.', 'К распродаже'],
            EmailMarketingMainType::Referral => [
                'Пригласите друга',
                'Поделитесь личной ссылкой. Когда друг сделает первый заказ, вы оба получите бонусные баллы.',
                'Ваша ссылка в аккаунте, в разделе бонусов.',
                'Поделиться ссылкой',
            ],
            EmailMarketingMainType::WishlistDigest => [
                'На этой неделе в избранном',
                'Изменились товары из избранного: цены снизились, есть новинки.',
                '',
                'Открыть избранное',
            ],
            EmailMarketingMainType::NewArrivals => [
                'Новинки любимого бренда',
                'Новые товары бренда, на который вы подписаны.',
                '',
                'Открыть страницу бренда',
            ],
        };
        $title = $title === '' ? $defaultTitle : $title;
        $text = $text === '' ? $defaultText : $text;
        $content = match ($type) {
            EmailMarketingMainType::Subscribe => EmailPartsCode::drawEmailPartsCode($title, $text, $code),
            EmailMarketingMainType::Promo,
            EmailMarketingMainType::Referral => EmailPartsWelcome::drawEmailPartsWelcome($title, $text, $list, $note, $buttonText, $href),
            EmailMarketingMainType::WishlistDigest,
            EmailMarketingMainType::NewArrivals => EmailPartsProductList::drawEmailPartsProductList($title, $text, $products, $buttonText, $href),
        };

        return static::draw([
            'content' => $content,
            'layout' => $layout + ['title' => $title, 'preheader' => $text, 'hasUnsubscribe' => true],
        ]);
    }
}
