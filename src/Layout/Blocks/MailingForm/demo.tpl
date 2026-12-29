<?php

/**
 * Демо секции «Рассылка»: тексты из макета (витрина Layout\LayoutShowcase, раздел «Секции»)
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\MailingForm\Layout as MailingForm;

?>
<?= MailingForm::drawMailingForm(
    title: 'Узнавайте о скидках первыми!',
    text: 'Подпишитесь на рассылку ради эксклюзивных предложений',
) ?>
