<?php

/**
 * Демо Notice: все стили; с иконкой и без, с закрытием, с кнопкой, только заголовок (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\Layout as Notice;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeStyle;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeTheme;

$noticeTheme = UIFeedbackNoticeTheme::from($theme);
$text = 'Строка под заголовком: что случилось и что делать';
$action = Button::drawUIButtonsMain(
    text: 'Действие',
    style: UIButtonsMainStyle::Monochrome,
    size: UIButtonsMainSize::Small,
    theme: UIButtonsMainTheme::from($theme),
);

?>
<?php foreach (UIFeedbackNoticeStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <div class="ui-showcase__grid">
        <?= Notice::drawUIFeedbackNotice(
            title: 'С иконкой, закрытием и кнопкой',
            text: $text,
            style: $style,
            theme: $noticeTheme,
            close: true,
            buttons: $action,
        ) ?>
        <?= Notice::drawUIFeedbackNotice(title: 'С иконкой', text: $text, style: $style, theme: $noticeTheme) ?>
        <?= Notice::drawUIFeedbackNotice(title: 'Без иконки', text: $text, style: $style, theme: $noticeTheme, icon: false) ?>
        <?= Notice::drawUIFeedbackNotice(title: 'Только заголовок', style: $style, theme: $noticeTheme) ?>
        <?= Notice::drawUIFeedbackNotice(
            title: 'Без иконки, с закрытием',
            text: $text,
            style: $style,
            theme: $noticeTheme,
            icon: false,
            close: true,
        ) ?>
    </div>
<?php endforeach; ?>
