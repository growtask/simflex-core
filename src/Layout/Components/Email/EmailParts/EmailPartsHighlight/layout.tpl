<?php
/** @var array $data */

use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$background = EmailStyle::COLOR_HIGHLIGHT;
$valueStyle = EmailStyle::text(24, EmailStyle::COLOR_DARK, 700, '24px') . 'word-break:break-word;';
?>
<table <?= EmailMarkup::TABLE ?> width="100%" bgcolor="<?= $background ?>" style="background-color:<?= $background ?>;border-radius:<?= EmailStyle::RADIUS_BLOCK ?>;"><tr>
<td align="left" style="padding:16px 20px;"><?= EmailMarkup::stack([
    '<p style="' . EmailStyle::text(13, EmailStyle::COLOR_TEXT, 400, '20px') . '">' . EmailStyle::escape($data['label']) . '</p>',
    '<p style="' . $valueStyle . '">' . EmailStyle::escape($data['value']) . '</p>',
], 4) ?></td>
</tr></table>
