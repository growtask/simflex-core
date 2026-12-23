<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Feedback\FeedbackNotice\FeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\Feedback\FeedbackNotice\Layout as Notice;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$buttonTheme = ButtonMainTheme::from($data['theme']);

$buttons = $data['changesLink'] === '' ? '' : Button::drawButtonMain(
    className: 'info-update__changes',
    text: $esc($data['changesText']),
    link: $data['changesLink'],
    style: ButtonMainStyle::Monochrome,
    size: ButtonMainSize::Small,
    theme: $buttonTheme
);
// data-sf-notice-close: блок убирает скрипт уведомления (с переносом фокуса)
$buttons .= Button::drawButtonMain(
    className: 'info-update__accept',
    text: $esc($data['acceptText']),
    style: ButtonMainStyle::Flat,
    size: ButtonMainSize::Small,
    theme: $buttonTheme,
    attributes: ['data-info-update-accept' => '', 'data-sf-notice-close' => '']
);
?>

<?= Notice::drawFeedbackNotice(
    title: $data['title'],
    text: $data['text'],
    theme: FeedbackNoticeTheme::from($data['theme']),
    close: true,
    buttons: $buttons,
    className: trim('info-update ' . $data['className']),
    attributes: $data['attributes']
) ?>
