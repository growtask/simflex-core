<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\EmailPartsButtonStyle;
use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Mail\EmailMarkup;

// 2 % ширины письма — зазор 12 px между колонками
$count = count($data['actions']);
$width = floor((100 - 2 * ($count - 1)) / $count);
?>
<table <?= EmailMarkup::TABLE ?> width="100%"><tr>
<?php foreach ($data['actions'] as $index => $action): ?>
<?php if ($index > 0): ?>
<td class="email-column-gap" width="12" style="width:12px;font-size:0;line-height:0;">&nbsp;</td>
<?php endif ?>
<td class="email-column" width="<?= $width ?>%" valign="top"><?= EmailPartsButton::drawEmailPartsButton(
    text: $action['text'],
    href: $action['href'],
    style: EmailPartsButtonStyle::Secondary,
    isWide: true,
) ?></td>
<?php endforeach ?>
</tr></table>
