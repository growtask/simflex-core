<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeStyle;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\Layout as Notice;
use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationProgress\Layout as Progress;
use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationProgress\UINavigationProgressTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['info-meta', "info-meta-theme_{$data['theme']}", $data['className']];
$buttonTheme = UIButtonsMainTheme::from($data['theme']);
?>

<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php if ($data['progress']): ?>
        <?= Progress::drawUINavigationProgress(
            target: $data['progressTarget'],
            fixed: $data['progressFixed'],
            theme: UINavigationProgressTheme::from($data['theme']),
            className: 'info-meta__progress'
        ) ?>
    <?php endif; ?>

    <?php if ($data['archive']): ?>
        <?= Notice::drawUIFeedbackNotice(
            title: 'Это архивная версия',
            text: $data['archiveText'],
            style: UIFeedbackNoticeStyle::Alert,
            theme: UIFeedbackNoticeTheme::from($data['theme']),
            buttons: $data['currentLink'] === '' ? '' : Button::drawUIButtonsMain(
                text: 'Открыть действующую версию',
                link: $data['currentLink'],
                style: UIButtonsMainStyle::Monochrome,
                size: UIButtonsMainSize::Small,
                theme: $buttonTheme
            ),
            className: 'info-meta__notice'
        ) ?>
    <?php endif; ?>

    <?php if ($data['facts']): ?>
        <dl class="info-meta__facts">
            <?php foreach ($data['facts'] as $label => $value): ?>
                <div class="info-meta__fact">
                    <dt class="info-meta__label"><?= $esc($label) ?></dt>
                    <dd class="info-meta__value"><?= $esc($value) ?></dd>
                </div>
            <?php endforeach; ?>
        </dl>
    <?php endif; ?>

    <?php if ($data['pdfLink'] !== '' || $data['print']): ?>
        <div class="info-meta__actions">
            <?php if ($data['pdfLink'] !== ''): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'info-meta__download',
                    text: 'Скачать PDF',
                    link: $data['pdfLink'],
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Small,
                    theme: $buttonTheme,
                    attributes: ['download' => '', 'aria-label' => 'Скачать PDF'],
                    iconLeft: 'download'
                ) ?>
            <?php endif; ?>
            <?php if ($data['print']): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'info-meta__print',
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Small,
                    theme: $buttonTheme,
                    attributes: ['data-info-print' => '', 'aria-label' => 'Печать', 'title' => 'Печать'],
                    iconLeft: 'printer'
                ) ?>
            <?php endif; ?>
        </div>
    <?php endif; ?>
</div>
