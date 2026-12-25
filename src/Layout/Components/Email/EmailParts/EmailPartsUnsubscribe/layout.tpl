<?php
/** @var array $data */

use Simflex\Core\Mail\EmailStyle;

$shop = $data['siteName'] !== '' ? " «{$data['siteName']}»" : '';
?>
<p style="<?= EmailStyle::text(11, EmailStyle::COLOR_MUTED, 400, '16px') ?>">Вы получили это письмо, так как подписались на новости и уведомления магазина<?= EmailStyle::escape($shop) ?>.
<?php if ($data['href'] !== ''): ?>
<a href="<?= EmailStyle::escape($data['href']) ?>" target="_blank" style="color:<?= EmailStyle::COLOR_MUTED ?>;text-decoration:underline;">Отписаться или настроить рассылку</a>.
<?php endif ?>
</p>
