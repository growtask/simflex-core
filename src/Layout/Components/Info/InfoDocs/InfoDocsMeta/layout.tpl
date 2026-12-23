<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Feedback\FeedbackNotice\FeedbackNoticeStyle;
use Simflex\Core\Layout\Components\UI\Feedback\FeedbackNotice\FeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\Feedback\FeedbackNotice\Layout as Notice;
use Simflex\Core\Layout\Components\UI\Navigation\NavigationProgress\Layout as Progress;
use Simflex\Core\Layout\Components\UI\Navigation\NavigationProgress\NavigationProgressTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['info-meta', "info-meta-theme_{$data['theme']}", $data['className']];
$buttonTheme = ButtonMainTheme::from($data['theme']);
?>

<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php if ($data['progress']): ?>
        <?= Progress::drawNavigationProgress(
            target: $data['progressTarget'],
            fixed: $data['progressFixed'],
            theme: NavigationProgressTheme::from($data['theme']),
            className: 'info-meta__progress'
        ) ?>
    <?php endif; ?>

    <?php if ($data['archive']): ?>
        <?= Notice::drawFeedbackNotice(
            title: 'Это архивная версия',
            text: $data['archiveText'],
            style: FeedbackNoticeStyle::Alert,
            theme: FeedbackNoticeTheme::from($data['theme']),
            buttons: $data['currentLink'] === '' ? '' : Button::drawButtonMain(
                text: 'Открыть действующую версию',
                link: $data['currentLink'],
                style: ButtonMainStyle::Monochrome,
                size: ButtonMainSize::Small,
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
                <?= Button::drawButtonMain(
                    className: 'info-meta__download',
                    text: 'Скачать PDF',
                    link: $data['pdfLink'],
                    style: ButtonMainStyle::Secondary,
                    size: ButtonMainSize::Small,
                    theme: $buttonTheme,
                    attributes: ['download' => '', 'aria-label' => 'Скачать PDF'],
                    iconLeft: 'download'
                ) ?>
            <?php endif; ?>
            <?php if ($data['print']): ?>
                <?= Button::drawButtonMain(
                    className: 'info-meta__print',
                    style: ButtonMainStyle::Secondary,
                    size: ButtonMainSize::Small,
                    theme: $buttonTheme,
                    attributes: ['data-info-print' => '', 'aria-label' => 'Печать', 'title' => 'Печать'],
                    iconLeft: 'printer'
                ) ?>
            <?php endif; ?>
        </div>
    <?php endif; ?>
</div>
