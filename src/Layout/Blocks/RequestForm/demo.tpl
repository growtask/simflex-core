<?php

/**
 * Демо секции «Связаться с нами»: тексты из макета (витрина Layout\LayoutShowcase, раздел «Секции»)
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\RequestForm\Layout as RequestForm;

?>
<?= RequestForm::drawRequestForm(
    title: 'Связаться с нами',
    text: 'Заполните форму и получите консультацию',
    image: '/assets/default/images/banner/form.webp',
) ?>
