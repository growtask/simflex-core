<?php

namespace Simflex\Core\Layout\Components\Promo\Offers\OfferSubscribe;

/**
 * Состояние модуля подписки (Figma: Promo/Offers/subscribe, свойство state): default - форма, error - ошибка в поле или согласии, sending - отправка, success - промокод отправлен
 */
enum OfferSubscribeState: string
{
    case Default = 'default';
    case Error = 'error';
    case Sending = 'sending';
    case Success = 'success';
}
