<?php
/** @var array $data */

use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$background = EmailStyle::COLOR_DARK;
$logoStyle = 'display:block;width:120px;height:32px;' . EmailStyle::text(16, '#ffffff', 700, '32px');
?>
<table <?= EmailMarkup::TABLE ?> width="100%" bgcolor="<?= $background ?>" style="background-color:<?= $background ?>;border-radius:<?= EmailStyle::RADIUS_CONTROL ?>;"><tr>
<td align="left" valign="middle" style="padding:8px 16px;">
<a href="<?= EmailStyle::escape($data['href']) ?>" target="_blank" style="text-decoration:none;"><img src="<?= EmailStyle::escape($data['logoSrc']) ?>" width="120" height="32" alt="<?= EmailStyle::escape($data['siteName']) ?>" style="<?= $logoStyle ?>"></a>
</td>
<?php if ($data['tagline'] !== ''): ?>
<td align="left" valign="middle" width="214" style="width:214px;padding:8px 16px 8px 0;">
<p style="<?= EmailStyle::text(13, EmailStyle::COLOR_LIGHT, 400, '20px') ?>"><?= EmailStyle::escape($data['tagline']) ?></p>
</td>
<?php endif ?>
</tr></table>
