<?php

/**
 * Демо EmailFeedbackMain: все письма об отзывах и вопросах (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailFeedback\EmailFeedbackMain\EmailFeedbackMainType;
use Simflex\Core\Layout\Components\Email\EmailFeedback\EmailFeedbackMain\Layout as EmailFeedbackMain;
use Simflex\Core\Mail\EmailDemo;

?>
<?php foreach (EmailFeedbackMainType::cases() as $type): ?>
    <?= EmailDemo::show($type->value, EmailFeedbackMain::drawEmailFeedbackMain(
        type: $type,
        href: '#',
        name: 'Алексей',
        productName: 'Наушники X2',
        points: 50,
        reason: 'в нём ссылка на другой сайт',
        layout: EmailDemo::LAYOUT,
    )) ?>
<?php endforeach ?>
