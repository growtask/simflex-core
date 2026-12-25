<?php

/**
 * Демо EmailPartsCode: код и длинный код с примечанием (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsCode\Layout as EmailPartsCode;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Код', EmailPartsCode::drawEmailPartsCode(
    'Ваш код для входа',
    'Добро пожаловать в «Ваш магазин»! Чтобы завершить вход, введите этот код на сайте:',
    '368534',
)) ?>
<?= EmailDemo::showPart('Длинный код и примечание', EmailPartsCode::drawEmailPartsCode(
    'Новый пароль',
    'Войдите с новым паролем и смените его в аккаунте.',
    'kT4vQ9mZx2LpR7wB',
    'Если вы не запрашивали сброс, напишите в поддержку.',
)) ?>
