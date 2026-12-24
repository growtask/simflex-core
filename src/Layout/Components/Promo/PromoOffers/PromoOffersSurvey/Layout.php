<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey;

use Simflex\Core\Layout\LayoutBase;

/**
 * Модуль опроса для `Base\BaseModal\BaseModalMain` (Figma: Promo/Offers/survey): заголовок, пять звёзд, необязательный комментарий и
 * кнопки «Отправить» и «Пропустить»; в состоянии sent - «Спасибо!». Своей заливки и скругления у модуля нет (их даёт окно).
 * Звёзды - группа `role="radiogroup"` из кнопок `role="radio"` (стрелки переключают оценку). Выбор оценки открывает комментарий
 * и кнопки (state rated). «Отправить» шлёт на модуль отменяемое событие `offer-survey:submit` (detail: { rating, comment });
 * если код сайта его отменил, он отправляет данные сам и показывает итог через
 * `window.SfOfferSurvey.setState(root, 'sent' | 'error' | 'rated', { error })`. «Пропустить» шлёт `offer-survey:skip` и закрывает
 * окно (элемент с `data-modal-close` внутри модуля делает это сам).
 *
 * Классы-связи с Figma: .offer-survey (survey), __text, __title, __desc, __stars (stars), __star (rating), __form (form),
 * __actions (actions), __send (send), __skip (skip), __done (sent), __marker.
 */
class Layout extends LayoutBase
{
    /**
     * @param int $rating Оценка 0-5 (для rated и error, по умолчанию 4)
     * @param string $error Текст ошибки под комментарием в состоянии error
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersSurvey(
        string                 $title = '',
        string                 $text = '',
        string                 $commentLabel = 'Комментарий',
        string                 $commentPlaceholder = 'Что улучшить',
        string                 $sendText = 'Отправить',
        string                 $skipText = 'Пропустить',
        string                 $sentTitle = 'Спасибо!',
        string                 $sentText = 'Ваш ответ помогает улучшить сервис.',
        string                 $error = 'Не удалось отправить. Повторите.',
        int                    $rating = 0,
        string                 $comment = '',
        string                 $name = 'rating',
        PromoOffersSurveyState $state = PromoOffersSurveyState::Default,
        PromoOffersSurveyStyle $style = PromoOffersSurveyStyle::Desktop,
        PromoOffersSurveyTheme $theme = PromoOffersSurveyTheme::Light,
        string                 $className = '',
        array                  $attributes = []
    ): string {
        if (trim($title) === '') {
            return '';
        }
        $rating = max(0, min(5, $rating));
        if ($rating === 0 && in_array($state, [PromoOffersSurveyState::Rated, PromoOffersSurveyState::Error], true)) {
            $rating = 4;
        }

        return static::draw(compact(
            'title',
            'text',
            'commentLabel',
            'commentPlaceholder',
            'sendText',
            'skipText',
            'sentTitle',
            'sentText',
            'error',
            'rating',
            'comment',
            'name',
            'className',
            'attributes'
        ) + [
            'state' => $state->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
