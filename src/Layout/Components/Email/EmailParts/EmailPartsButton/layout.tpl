<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\EmailPartsButtonStyle;
use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

[$background, $color] = match ($data['style']) {
    EmailPartsButtonStyle::Primary => [EmailStyle::COLOR_PRIMARY, '#ffffff'],
    EmailPartsButtonStyle::Secondary => [EmailStyle::COLOR_LIGHT, EmailStyle::COLOR_DARK],
};
$linkStyle = EmailStyle::text(16, $color, 600)
    . 'display:' . ($data['isWide'] ? 'block' : 'inline-block') . ';padding:12px 20px;mso-padding-alt:0;'
    . 'text-align:center;text-decoration:none;border-radius:' . EmailStyle::RADIUS_CONTROL . ';';
?>
<table <?= EmailMarkup::TABLE ?><?= $data['isWide'] ? ' width="100%"' : '' ?>><tr>
<td align="center" bgcolor="<?= $background ?>" style="background-color:<?= $background ?>;border-radius:<?= EmailStyle::RADIUS_CONTROL ?>;mso-padding-alt:12px 20px;">
<a href="<?= EmailStyle::escape($data['href']) ?>" target="_blank" style="<?= $linkStyle ?>"><?= EmailStyle::escape($data['text']) ?></a>
</td>
</tr></table>
