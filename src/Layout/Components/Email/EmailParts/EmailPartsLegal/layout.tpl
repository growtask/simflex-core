<?php
/** @var array $data */

use Simflex\Core\Mail\EmailStyle;
?>
<p style="<?= EmailStyle::text(11, EmailStyle::COLOR_MUTED, 400, '16px') ?>"><?= EmailStyle::escape($data['text']) ?></p>
