<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Mail\EmailMarkup;
use Simflex\Core\Mail\EmailStyle;

// знак и текст в разных ячейках: вторая строка пункта встаёт под текст, а отступы <ul> у почтовых программ разные
$items = array_map(
    static fn(string $item): string => '<table ' . EmailMarkup::TABLE . '><tr><td width="12" valign="top" style="width:12px;'
        . EmailStyle::text() . '">•</td><td align="left" style="' . EmailStyle::text() . '">' . EmailStyle::escape($item)
        . '</td></tr></table>',
    $data['list']
);
?>
<?= EmailMarkup::card([
    ...EmailMarkup::getHeading($data['title'], $data['text']),
    EmailMarkup::stack($items, 4),
    EmailMarkup::paragraph($data['note']),
    EmailPartsButton::drawEmailPartsButton($data['buttonText'], $data['buttonHref']),
]) ?>
