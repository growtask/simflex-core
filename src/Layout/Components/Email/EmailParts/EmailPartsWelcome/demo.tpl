<?php

/**
 * Демо EmailPartsWelcome: список, баллы и короткая карточка (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome\Layout as EmailPartsWelcome;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::showPart('Приветствие', EmailPartsWelcome::drawEmailPartsWelcome(
    'Добро пожаловать, Алексей',
    'Спасибо за регистрацию в «Ваш магазин». Теперь вы можете:',
    ['Следить за заказами в аккаунте', 'Копить бонусные баллы', 'Сохранять избранные товары'],
    'Для начала выберите товар в каталоге.',
    'В каталог',
    '#',
)) ?>
<?= EmailDemo::showPart('Баллы начислены', EmailPartsWelcome::drawEmailPartsWelcome(
    'Баллы начислены',
    'Алексей, хорошие новости! Баллы за заказ зачислены на ваш счёт.',
    ['+500 баллов за заказ № 01-01', 'Баланс: 1 280 баллов', '1 балл = 1 ₽'],
    'Потратьте баллы на следующий заказ.',
    'История',
    '#',
)) ?>
<?= EmailDemo::showPart('Без списка и примечания', EmailPartsWelcome::drawEmailPartsWelcome(
    'Ваш отзыв опубликован',
    'Спасибо, Алексей! Ваш отзыв виден другим покупателям.',
    buttonText: 'Смотреть отзыв',
    buttonHref: '#',
)) ?>
