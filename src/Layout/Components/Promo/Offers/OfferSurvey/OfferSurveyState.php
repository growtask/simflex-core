<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferSurvey;

/**
 * Состояние модуля опроса (Figma: Promo/Offers/survey, свойство state): default - только звёзды, rated - звёзды, комментарий и кнопки, sent - «Спасибо!», error - не удалось отправить
 */
enum OfferSurveyState: string
{
    case Default = 'default';
    case Rated = 'rated';
    case Sent = 'sent';
    case Error = 'error';
}
