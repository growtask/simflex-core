<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsProduct\Layout as EmailPartsProduct;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsThumb\Layout as EmailPartsThumb;
use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$product = $data['product'];
$nameStyle = EmailStyle::text(16, EmailStyle::COLOR_DARK, 700, '20px') . 'text-decoration:none;';
$name = $product['href'] !== ''
    ? '<a href="' . EmailStyle::escape($product['href']) . '" target="_blank" style="' . $nameStyle . '">' . EmailStyle::escape($product['name']) . '</a>'
    : EmailStyle::escape($product['name']);
$oldPriceStyle = EmailStyle::text(16, EmailStyle::COLOR_MUTED, 400, '20px') . 'text-decoration:line-through;';
?>
<?php if ($data['isRow']): ?>
<table <?= EmailMarkup::TABLE ?> width="100%"><tr>
<td width="<?= EmailPartsThumb::SIZE ?>" valign="middle" style="width:<?= EmailPartsThumb::SIZE ?>px;"><?= EmailPartsThumb::drawEmailPartsThumb(
    name: '',
    image: $product['image'],
    href: $product['href'],
) ?></td>
<td align="left" valign="middle" style="padding:0 0 0 16px;">
<p style="<?= $nameStyle ?>"><?= $name ?></p>
<?php if ($product['price'] !== ''): ?>
<p style="<?= EmailStyle::text(16, EmailStyle::COLOR_DARK, 600, '20px') ?>"><?= EmailStyle::escape($product['price']) ?>
<?php if ($product['oldPrice'] !== ''): ?>
<span style="padding:0 0 0 8px;"><s style="<?= $oldPriceStyle ?>"><?= EmailStyle::escape($product['oldPrice']) ?></s></span>
<?php endif ?>
</p>
<?php endif ?>
<?php if ($product['stock'] !== ''): ?>
<p style="<?= EmailStyle::text(13, EmailStyle::COLOR_SUCCESS, 400, '20px') ?>"><?= EmailStyle::escape($product['stock']) ?></p>
<?php endif ?>
</td>
</tr></table>
<?php else: ?>
<?= EmailMarkup::card([
    ...EmailMarkup::getHeading($data['title'], $data['text']),
    EmailPartsProduct::drawEmailPartsProductRow($product),
    EmailPartsButton::drawEmailPartsButton($data['buttonText'], $data['buttonHref']),
]) ?>
<?php endif ?>
