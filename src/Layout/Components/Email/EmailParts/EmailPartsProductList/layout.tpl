<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsButton\Layout as EmailPartsButton;
use Simflex\Core\Mail\EmailMarkup;
?>
<?= EmailMarkup::card([
    ...EmailMarkup::getHeading($data['title'], $data['text']),
    ...$data['rows'],
    EmailPartsButton::drawEmailPartsButton($data['buttonText'], $data['buttonHref']),
]) ?>
