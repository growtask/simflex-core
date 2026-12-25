<?php

/**
 * Демо EmailPartsLayout: каркас со всеми общими частями (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLayout\Layout as EmailPartsLayout;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome\Layout as EmailPartsWelcome;
use Simflex\Core\Mail\EmailDemo;

?>
<?= EmailDemo::show('Все общие части', EmailPartsLayout::drawEmailPartsLayout(...EmailDemo::LAYOUT + [
    'content' => EmailPartsWelcome::drawEmailPartsWelcome('Содержимое письма', 'Сюда письмо передаёт свою карточку.'),
    'title' => 'Каркас письма',
    'preheader' => 'Этот текст почтовая программа показывает после темы',
    'hasUnsubscribe' => true,
])) ?>
