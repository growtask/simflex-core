<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSubscribe;

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\Layout as PromoOffersCoupon;
use Simflex\Core\Layout\LayoutBase;

/**
 * Модуль подписки для `Base\BaseModal\BaseModalMain` (Figma: Promo/Offers/subscribe): картинка, предложение, поле e-mail, согласие,
 * кнопка и примечание; в состоянии success - «Проверьте почту» и промокод. Своей заливки и скругления у модуля нет (их даёт
 * окно). Состояния error, sending и success сервер выводит при загрузке; скрипт сам проверяет e-mail и согласие (error),
 * на отправке ставит sending и шлёт на модуль отменяемое событие `offer-subscribe:submit` (`detail`: `{ email, form }`).
 * Если код сайта отменил событие (`preventDefault`) и отправляет данные сам, итог он показывает через
 * `window.SfOfferSubscribe.setState(root, 'success' | 'default' | 'error', { email, error })`; иначе форма уходит обычным
 * POST на `action`. Промокод для success передаётся в `coupon`: карточка выводится скрытой и показывается скриптом.
 *
 * Классы-связи с Figma: .offer-subscribe (subscribe), __img (img-block), __text, __title, __desc, __form (form),
 * __submit (submit), __note, __result (success), __marker, __coupon.
 */
class Layout extends LayoutBase
{
    /**
     * @param array{code?:string,title?:string,terms?:string} $coupon Промокод для успеха; без `code` карточки нет
     * @param string $action Адрес отправки формы
     * @param string $email Введённый адрес (для повторного показа после ошибки)
     * @param string $error Текст ошибки под полем в состоянии error
     * @param string $consentError Подсказка, если согласие не отмечено (скрипт показывает её сам)
     * @param string $successText Текст успеха; `%email%` заменяется адресом
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersSubscribe(
        string                    $title = '',
        string                    $text = '',
        string                    $image = '',
        string                    $imageAlt = '',
        string                    $action = '',
        string                    $email = '',
        string                    $placeholder = 'name@example.com',
        string                    $consentText = 'Согласен на рассылку по почте',
        string                    $buttonText = 'Получить скидку',
        string                    $note = 'Отписаться можно в любой момент.',
        string                    $error = 'Введите верную почту',
        string                    $consentError = 'Нужно согласие на рассылку',
        string                    $successTitle = 'Проверьте почту',
        string                    $successText = 'Промокод отправили на %email%. Действует 7 дней.',
        array                     $coupon = [],
        PromoOffersSubscribeState $state = PromoOffersSubscribeState::Default,
        PromoOffersSubscribeStyle $style = PromoOffersSubscribeStyle::Desktop,
        PromoOffersSubscribeTheme $theme = PromoOffersSubscribeTheme::Light,
        string                    $className = '',
        array                     $attributes = []
    ): string {
        if (trim($title) === '') {
            return '';
        }
        // Карточка промокода нужна и сервису, и скрипту (после отправки): подключаем её стили
        PromoOffersCoupon::drawPromoOffersCoupon(code: ' ');

        return static::draw(compact(
            'title',
            'text',
            'image',
            'imageAlt',
            'action',
            'email',
            'placeholder',
            'consentText',
            'buttonText',
            'note',
            'error',
            'consentError',
            'successTitle',
            'successText',
            'coupon',
            'className',
            'attributes'
        ) + [
            'state' => $state->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
