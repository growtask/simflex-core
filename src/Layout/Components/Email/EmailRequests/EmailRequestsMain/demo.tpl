<?php

/**
 * Демо EmailRequestsMain: заявки на звонок и услугу (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailRequests\EmailRequestsMain\EmailRequestsMainType;
use Simflex\Core\Layout\Components\Email\EmailRequests\EmailRequestsMain\Layout as EmailRequestsMain;
use Simflex\Core\Mail\EmailDemo;

?>
<?php foreach (EmailRequestsMainType::cases() as $type): ?>
    <?= EmailDemo::show($type->value, EmailRequestsMain::drawEmailRequestsMain(
        type: $type,
        href: '#',
        time: 'в течение 15 минут в рабочее время (9:00–21:00)',
        phone: '+7 (495) 123-45-67',
        number: 'S-001',
        service: 'Установка',
        layout: EmailDemo::LAYOUT,
    )) ?>
<?php endforeach ?>
