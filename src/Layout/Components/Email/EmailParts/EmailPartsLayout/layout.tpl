<?php
/** @var array $data */

use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

$width = EmailStyle::WIDTH;
?>
<!DOCTYPE html>
<html lang="ru" xmlns="http://www.w3.org/1999/xhtml" xmlns:o="urn:schemas-microsoft-com:office:office">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="x-apple-disable-message-reformatting">
<meta name="format-detection" content="telephone=no, date=no, address=no, email=no">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<title><?= EmailStyle::escape($data['title']) ?></title>
<!--[if mso]>
<xml><o:OfficeDocumentSettings><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml>
<style>* { font-family: Arial, sans-serif !important; }</style>
<![endif]-->
<style>
:root { color-scheme: light; }
body { margin: 0; padding: 0; -webkit-text-size-adjust: 100%; -ms-text-size-adjust: 100%; }
table { border-collapse: separate; mso-table-lspace: 0; mso-table-rspace: 0; }
img { border: 0; outline: none; -ms-interpolation-mode: bicubic; }
@media (max-width: 599px) {
.email-card { padding: 20px !important; }
.email-column { display: block !important; width: auto !important; }
.email-column-gap { display: block !important; width: auto !important; height: 12px !important; }
.email-footer { padding: 24px 20px !important; }
.email-footer-contacts { padding-bottom: 24px !important; }
.email-code { font-size: 32px !important; line-height: 36px !important; }
}
</style>
</head>
<?php // своего фона у письма нет: виден фон почтовой программы ?>
<body style="margin:0;padding:0;">
<?php if ($data['preheader'] !== ''): ?>
<?= EmailStyle::TEXT_SKIP_START ?>
<div style="display:none;max-height:0;overflow:hidden;mso-hide:all;font-size:1px;line-height:1px;color:transparent;">
<?= EmailStyle::escape($data['preheader']) ?>
<?php // невидимые пробелы: в списке писем после прехедера не показывается начало письма ?>
<?= str_repeat('&#847;&zwnj;&nbsp;', 60) ?>
</div>
<?= EmailStyle::TEXT_SKIP_END ?>
<?php endif ?>
<table <?= EmailMarkup::TABLE ?> width="100%">
<tr><td align="center" style="padding:<?= EmailStyle::GAP ?>px 0;">
<!--[if mso]><table <?= EmailMarkup::TABLE ?> width="<?= $width ?>"><tr><td><![endif]-->
<div style="width:100%;max-width:<?= $width ?>px;margin:0 auto;">
<?= $data['content'] ?>
</div>
<!--[if mso]></td></tr></table><![endif]-->
</td></tr>
</table>
</body>
</html>
