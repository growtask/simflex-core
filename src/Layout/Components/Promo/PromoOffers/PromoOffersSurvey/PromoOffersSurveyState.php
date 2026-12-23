<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersSurvey;

/**
 * Состояние модуля опроса (Figma: Promo/Offers/survey, свойство state): default - только звёзды, rated - звёзды, комментарий и кнопки, sent - «Спасибо!», error - не удалось отправить
 */
enum PromoOffersSurveyState: string
{
    case Default = 'default';
    case Rated = 'rated';
    case Sent = 'sent';
    case Error = 'error';
}
