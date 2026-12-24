<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\Layout as Notice;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$buttonTheme = UIButtonsMainTheme::from($data['theme']);

$buttons = $data['changesLink'] === '' ? '' : Button::drawUIButtonsMain(
    className: 'info-update__changes',
    text: $esc($data['changesText']),
    link: $data['changesLink'],
    style: UIButtonsMainStyle::Monochrome,
    size: UIButtonsMainSize::Small,
    theme: $buttonTheme
);
// data-sf-notice-close: блок убирает скрипт уведомления (с переносом фокуса)
$buttons .= Button::drawUIButtonsMain(
    className: 'info-update__accept',
    text: $esc($data['acceptText']),
    style: UIButtonsMainStyle::Flat,
    size: UIButtonsMainSize::Small,
    theme: $buttonTheme,
    attributes: ['data-info-update-accept' => '', 'data-sf-notice-close' => '']
);
?>

<?= Notice::drawUIFeedbackNotice(
    title: $data['title'],
    text: $data['text'],
    theme: UIFeedbackNoticeTheme::from($data['theme']),
    close: true,
    buttons: $buttons,
    className: trim('info-update ' . $data['className']),
    attributes: $data['attributes']
) ?>
