<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsHighlight\Layout as EmailPartsHighlight;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsOrder\EmailPartsOrderStatus;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsThumb\Layout as EmailPartsThumb;
use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$statusColor = match ($data['statusStyle']) {
    EmailPartsOrderStatus::Default => EmailStyle::COLOR_DARK,
    EmailPartsOrderStatus::Success => EmailStyle::COLOR_SUCCESS,
    EmailPartsOrderStatus::Error => EmailStyle::COLOR_ERROR,
};
$title = EmailStyle::escape($data['title']);
if ($data['status'] !== '') {
    $title .= ' <span style="color:' . $statusColor . ';">' . EmailStyle::escape($data['status']) . '</span>';
}

$sections = '';
foreach ($data['sections'] as $index => $section) {
    if ($index > 0) {
        $sections .= '<tr><td style="padding:12px 0 6px;"><div style="height:1px;line-height:1px;font-size:0;background-color:'
            . EmailStyle::COLOR_LIGHT . ';">&nbsp;</div></td></tr>';
    }
    $sections .= '<tr><td align="left"><h2 style="' . EmailStyle::text(16, EmailStyle::COLOR_DARK, 600) . '">'
        . EmailStyle::escape($section['title']) . '</h2></td></tr>';
    $isFirst = true;
    foreach ($section['rows'] as $icon => $row) {
        $sections .= '<tr><td align="left" style="padding:' . ($isFirst ? 6 : 12) . 'px 0 0;"><table ' . EmailMarkup::TABLE . '><tr>'
            . '<td width="28" valign="top" style="width:28px;padding:2px 0 0;"><img src="' . EmailStyle::escape(EmailStyle::getImage('icon-' . $icon))
            . '" width="20" height="20" alt="" style="display:block;"></td>'
            . '<td align="left" style="' . EmailStyle::text() . '">' . EmailStyle::escape($row) . '</td></tr></table></td></tr>';
        $isFirst = false;
    }
}

// сетка миниатюр: 5 в ряд на компьютере, на телефоне перенос по ширине; Outlook рядом ставит только ячейки
$thumbs = '';
foreach ($data['products'] as $index => $product) {
    if ($index > 0) {
        $thumbs .= '<!--[if mso]></td>' . ($index % 5 === 0 ? '</tr><tr>' : '') . '<td valign="top"><![endif]-->';
    }
    $thumbs .= '<div style="display:inline-block;vertical-align:top;padding:0 10px 10px 0;">' . EmailPartsThumb::drawEmailPartsThumb(
        name: $product['name'],
        image: $product['image'] ?? '',
        qty: $product['qty'] ?? 0,
        href: $product['href'] ?? '',
    ) . '</div>';
}

$totals = [];
foreach ($data['totals'] as $label => $value) {
    $isLast = $label === array_key_last($data['totals']);
    $style = $isLast
        ? EmailStyle::text(16, EmailStyle::COLOR_DARK, 700, '16px') . 'text-transform:uppercase;'
        : EmailStyle::text(16, EmailStyle::COLOR_DARK);
    $style .= 'padding:' . ($totals ? 8 : 0) . 'px 0 8px;border-bottom:1px solid ' . EmailStyle::COLOR_LIGHT . ';';
    $totals[] = '<tr><td align="left" valign="top" style="' . $style . '">' . EmailStyle::escape($label) . '</td>'
        . '<td align="right" valign="top" style="' . $style . 'white-space:nowrap;">' . EmailStyle::escape($value) . '</td></tr>';
}
$card = EmailMarkup::TABLE . ' width="100%" bgcolor="' . EmailStyle::COLOR_CARD . '" style="background-color:' . EmailStyle::COLOR_CARD
    . ';border-radius:' . EmailStyle::RADIUS_CARD . ';"';
?>
<?= EmailMarkup::card([
    EmailMarkup::stack([
        '<h1 style="' . EmailStyle::title() . '">' . $title . '</h1>',
        EmailMarkup::paragraph($data['text']),
        EmailPartsHighlight::drawEmailPartsHighlight($data['highlightLabel'], $data['highlightValue']),
        EmailPartsButton::drawEmailPartsButton($data['buttonText'], $data['buttonHref']),
    ], 12),
    $sections === '' ? '' : '<table ' . EmailMarkup::TABLE . ' width="100%">' . $sections . '</table>',
], 14) ?>
<?php if ($data['products'] || $totals): ?>
<table <?= EmailMarkup::TABLE ?> width="100%"><tr><td height="<?= EmailStyle::GAP ?>" style="height:<?= EmailStyle::GAP ?>px;font-size:0;line-height:0;">&nbsp;</td></tr></table>
<table <?= $card ?>>
<tr><td align="left" style="padding:20px 20px 0;"><?= EmailMarkup::stack([
    '<h2 style="' . EmailStyle::text(16, EmailStyle::COLOR_DARK, 700, '16px') . 'text-transform:uppercase;">' . EmailStyle::escape($data['productsTitle']) . '</h2>',
    $data['productsCount'] === '' ? '' : '<p style="' . EmailStyle::text(13, EmailStyle::COLOR_MUTED, 400, '20px') . '">' . EmailStyle::escape($data['productsCount']) . '</p>',
], 12) ?></td></tr>
<?php if ($thumbs !== ''): ?>
<tr><td align="left" style="padding:12px 10px 0 20px;font-size:0;line-height:0;">
<!--[if mso]><table <?= EmailMarkup::TABLE ?>><tr><td valign="top"><![endif]--><?= $thumbs ?><!--[if mso]></td></tr></table><![endif]-->
</td></tr>
<?php endif ?>
<?php if ($totals): ?>
<tr><td align="left" style="padding:<?= $thumbs === '' ? 12 : 2 ?>px 20px 0;"><table <?= EmailMarkup::TABLE ?> width="100%"><?= implode('', $totals) ?></table></td></tr>
<?php endif ?>
<tr><td align="left" style="padding:12px 20px 20px;"><?= EmailPartsButton::drawEmailPartsButton($data['detailsText'], $data['detailsHref'], isWide: true) ?></td></tr>
</table>
<?php endif ?>
