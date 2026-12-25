<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsThumb\Layout as EmailPartsThumb;
use Simflex\Core\Mail\EmailStyle;

$size = EmailPartsThumb::SIZE;
$badgeStyle = EmailStyle::text(11, '#ffffff', 600, '12px') . 'display:inline-block;padding:0 6px;border-radius:100px;'
    . 'background-color:' . EmailStyle::COLOR_DARK . ';';
$imageStyle = "display:block;width:{$size}px;height:{$size}px;object-fit:cover;border-radius:" . EmailStyle::RADIUS_CONTROL . ';'
    . EmailStyle::text(11, EmailStyle::COLOR_MUTED, 400, '16px');
// количество — и в alt: оно видно без картинок и попадает в текстовую версию вместо бейджа
$alt = $data['name'] . ($data['qty'] > 0 ? ", {$data['qty']} шт." : '');
$image = '<img src="' . EmailStyle::escape($data['image']) . "\" width=\"$size\" height=\"$size\" alt=\""
    . EmailStyle::escape($alt) . "\" style=\"$imageStyle\">";
?>
<div style="width:<?= $size ?>px;font-size:0;line-height:0;text-align:left;">
<?php if ($data['qty'] > 0): ?>
<!--[if !mso]><!--><?= EmailStyle::TEXT_SKIP_START ?>

<div style="max-height:0;position:relative;opacity:0.999;"><div style="padding:6px 6px 0 0;text-align:right;font-size:0;line-height:12px;"><span style="<?= $badgeStyle ?>"><?= $data['qty'] ?></span></div></div>
<?= EmailStyle::TEXT_SKIP_END ?><!--<![endif]-->
<?php endif ?>
<?php if ($data['href'] !== ''): ?>
<a href="<?= EmailStyle::escape($data['href']) ?>" target="_blank" style="text-decoration:none;"><?= $image ?></a>
<?php else: ?>
<?= $image ?>
<?php endif ?>
<?php if ($data['qty'] > 0): ?>
<!--[if mso]><p style="<?= EmailStyle::text(11, EmailStyle::COLOR_TEXT, 400, '16px') ?>"><?= $data['qty'] ?> шт.</p><![endif]-->
<?php endif ?>
</div>
