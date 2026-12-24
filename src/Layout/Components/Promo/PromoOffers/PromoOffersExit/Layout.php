<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersExit;

use Simflex\Core\Layout\LayoutBase;

/**
 * Окно для уходящего посетителя, модуль для `Base\BaseModal\BaseModalMain` (Figma: Promo/Offers/exit): картинка, предложение,
 * карточка промокода `PromoOffersCoupon` и две кнопки. Своей заливки и скругления у модуля нет (их даёт окно).
 *
 * Если задан `modalId` (id окна `BaseModalMain`, в котором лежит модуль), скрипт сам открывает окно один раз за визит
 * (`sessionStorage`, ключ `simflex:offer-exit`): на компьютере - когда курсор уходит за верхний край страницы, на телефоне -
 * когда посетитель возвращается на вкладку после паузы. Условие включается через `delay` секунд после загрузки страницы.
 * События на модуле: `offer-exit:show` (когда скрипт открыл окно), `offer-exit:use` и `offer-exit:decline` (нажатия кнопок).
 *
 * Классы-связи с Figma: .offer-exit (exit), __img (img-block), __text, __title, __desc, __coupon, __actions (actions),
 * __use (use), __decline (decline).
 */
class Layout extends LayoutBase
{
    /**
     * @param array{code?:string,title?:string,terms?:string} $coupon Промокод (без `code` карточки нет)
     * @param string $useLink Адрес кнопки «Продолжить»; пусто - кнопка просто закрывает окно
     * @param string $modalId Id окна BaseModalMain для автопоказа; пусто - автопоказа нет
     * @param int $delay Через сколько секунд после загрузки страницы автопоказ включается
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersExit(
        string               $title = '',
        string               $text = '',
        string               $image = '',
        string               $imageAlt = '',
        array                $coupon = [],
        string               $useText = 'Продолжить покупки',
        string               $useLink = '',
        string               $declineText = 'Нет, спасибо',
        string               $modalId = '',
        int                  $delay = 5,
        PromoOffersExitStyle $style = PromoOffersExitStyle::Desktop,
        PromoOffersExitTheme $theme = PromoOffersExitTheme::Light,
        string               $className = '',
        array                $attributes = []
    ): string {
        if (trim($title) === '') {
            return '';
        }

        return static::draw(compact(
            'title',
            'text',
            'image',
            'imageAlt',
            'coupon',
            'useText',
            'useLink',
            'declineText',
            'modalId',
            'delay',
            'className',
            'attributes'
        ) + [
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
