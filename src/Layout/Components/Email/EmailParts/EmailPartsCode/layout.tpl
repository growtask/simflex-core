<?php
/** @var array $data */

use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

// жирность задаёт <b>: внутри жирного абзаца он стал бы ещё жирнее (900)
$codeStyle = EmailStyle::text(42, EmailStyle::COLOR_DARK, 400, '42px') . 'word-break:break-all;';
$code = '<p class="email-code" style="' . $codeStyle . '"><b>' . EmailStyle::escape($data['code']) . '</b></p>';
?>
<?= EmailMarkup::card([
    ...EmailMarkup::getHeading($data['title'], $data['text']),
    $code,
    EmailMarkup::paragraph($data['note']),
]) ?>
