<?php
/** @var array $data */

use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$background = EmailStyle::COLOR_DARK;
$contactStyle = EmailStyle::text(16, EmailStyle::COLOR_LINK_ON_DARK) . 'text-decoration:none;white-space:nowrap;';
$linkStyle = EmailStyle::text(16, EmailStyle::COLOR_LIGHT) . 'text-decoration:none;';
$columnStyle = static fn(int $width): string => "display:inline-block;width:100%;max-width:{$width}px;vertical-align:top;";

$contacts = [];
if ($data['phone'] !== '') {
    $contacts[] = '<a href="tel:' . EmailStyle::escape(preg_replace('/[^\d+]/', '', $data['phone'])) . '" style="' . $contactStyle . '">'
        . EmailStyle::escape($data['phone']) . '</a>';
}
if ($data['email'] !== '') {
    $contacts[] = '<a href="mailto:' . EmailStyle::escape($data['email']) . '" style="' . $contactStyle . '">'
        . EmailStyle::escape($data['email']) . '</a>';
}
if ($data['networks']) {
    $cells = '';
    foreach ($data['networks'] as $network) {
        $cells .= '<td style="padding:0 4px 0 0;"><a href="' . EmailStyle::escape($network['href']) . '" target="_blank" style="text-decoration:none;">'
            . '<img src="' . EmailStyle::escape($network['src']) . '" width="32" height="32" alt="' . $network['title']
            . '" style="display:block;' . EmailStyle::text(11, '#ffffff', 400, '32px') . '"></a></td>';
    }
    $contacts[] = '<table ' . EmailMarkup::TABLE . '><tr>' . $cells . '</tr></table>';
}
?>
<table <?= EmailMarkup::TABLE ?> width="100%" bgcolor="<?= $background ?>" style="background-color:<?= $background ?>;border-radius:<?= EmailStyle::RADIUS_CARD ?>;"><tr>
<td class="email-footer" align="left" style="padding:32px 28px;font-size:0;">
<!--[if mso]><table <?= EmailMarkup::TABLE ?> width="100%"><tr><td width="224" valign="top"><![endif]-->
<?php if ($contacts): ?>
<div class="<?= $data['columns'] ? 'email-footer-contacts' : '' ?>" style="<?= $columnStyle(224) ?>"><?= EmailMarkup::stack($contacts, 12) ?></div>
<?php endif ?>
<!--[if mso]></td><td valign="top"><![endif]-->
<?php if ($data['columns']): ?>
<div style="<?= $columnStyle(320) ?>">
<table <?= EmailMarkup::TABLE ?>><tr>
<?php foreach ($data['columns'] as $column): ?>
<td align="left" valign="top" style="padding:0 16px 0 0;"><?= EmailMarkup::stack(array_map(
    static fn(array $link): string => '<a href="' . EmailStyle::escape(EmailStyle::getUrl($link['href'])) . '" target="_blank" style="'
        . $linkStyle . '">' . EmailStyle::escape($link['text']) . '</a>',
    $column
), 8) ?></td>
<?php endforeach ?>
</tr></table>
</div>
<?php endif ?>
<!--[if mso]></td></tr></table><![endif]-->
</td>
</tr></table>
