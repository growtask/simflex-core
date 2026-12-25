<?php

namespace Simflex\Core\Layout\Components\Email\EmailRequests\EmailRequestsMain;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome\Layout as EmailPartsWelcome;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailStyle;

/**
 * Письма о заявках (Figma: E-mail/requests): заявка на звонок и заявка на услугу
 */
class Layout extends LayoutBase
{
    /**
     * @param string $href Адрес кнопки: каталог (Callback) или страница заявки (ServiceRequest); пусто — без кнопки
     * @param string $time Когда перезвонят: «в течение 15 минут в рабочее время (9:00–21:00)»
     * @param string|null $phone Телефон для тех, кто не хочет ждать; null — настройка phone
     * @param string $number Номер заявки на услугу
     * @param string $service Название услуги
     * @param array<string, mixed> $layout Аргументы EmailPartsLayout (шапка, подвал); без них — настройки сайта
     */
    public static function drawEmailRequestsMain(
        EmailRequestsMainType $type,
        string                $href = '',
        string                $time = 'в рабочее время',
        ?string               $phone = null,
        string                $number = '',
        string                $service = '',
        array                 $layout = [],
    ): string {
        $phone ??= EmailStyle::getSetting('phone');
        [$title, $text, $note, $buttonText] = match ($type) {
            EmailRequestsMainType::Callback => [
                'Мы получили заявку на звонок',
                "Перезвоним $time.",
                $phone === '' ? '' : "Если не хотите ждать, позвоните: $phone.",
                'В каталог',
            ],
            EmailRequestsMainType::ServiceRequest => [
                'Заявка принята',
                'Заявка' . ($number === '' ? '' : " № $number") . ($service === '' ? '' : " на услугу «{$service}»")
                    . '. Менеджер свяжется с вами в течение рабочего дня и уточнит детали.',
                '',
                'Детали заявки',
            ],
        };

        return static::draw([
            'content' => EmailPartsWelcome::drawEmailPartsWelcome($title, $text, [], $note, $buttonText, $href),
            'layout' => $layout + ['title' => $title, 'preheader' => $text],
        ]);
    }
}
