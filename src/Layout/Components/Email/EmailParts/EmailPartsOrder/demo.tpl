<?php

/**
 * Демо EmailPartsOrder: цвета состояния (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsOrder\EmailPartsOrderStatus;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsOrder\Layout as EmailPartsOrder;
use Simflex\Core\Mail\EmailDemo;

?>
<?php foreach (EmailPartsOrderStatus::cases() as $status): ?>
    <?= EmailDemo::showPart($status->value, EmailPartsOrder::drawEmailPartsOrder(
        title: 'Заказ № 001',
        text: 'Алексей, спасибо за заказ! Мы собираем его и сообщим, когда он будет готов.',
        status: match ($status) {
            EmailPartsOrderStatus::Default => 'Оформлен',
            EmailPartsOrderStatus::Success => 'Получен',
            EmailPartsOrderStatus::Error => 'Отменён',
        },
        statusStyle: $status,
        highlightLabel: 'Начислено баллов',
        highlightValue: '+500 баллов',
        buttonText: 'К заказу',
        buttonHref: '#',
        sections: [
            ['title' => 'Способ доставки', 'rows' => EmailDemo::DELIVERY],
            ['title' => 'Получатель', 'rows' => ['user' => EmailDemo::RECIPIENT]],
        ],
        productsCount: '158 товаров',
        products: EmailDemo::getOrderProducts(),
        totals: EmailDemo::TOTALS,
        detailsHref: '#',
    )) ?>
<?php endforeach ?>
