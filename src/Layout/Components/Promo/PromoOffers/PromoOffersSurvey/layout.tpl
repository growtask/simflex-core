<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as Input;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainStyle;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$dark = $data['theme'] === 'dark';
$state = $data['state'];
$sent = $state === 'sent';
$rated = in_array($state, ['rated', 'error'], true);
$rating = (int)$data['rating'];
$classes = ['offer-survey', "offer-survey-state_{$state}", "offer-survey-style_{$data['style']}", "offer-survey-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-survey' => '', 'data-state' => $state];
$labels = ['Ужасно', 'Плохо', 'Нормально', 'Хорошо', 'Отлично'];
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="offer-survey__view" data-offer-survey-view <?= $sent ? 'hidden' : '' ?>>
        <div class="offer-survey__text">
            <p class="offer-survey__title"><?= $esc($data['title']) ?></p>
            <?php if ($data['text'] !== ''): ?><p class="offer-survey__desc"><?= $esc($data['text']) ?></p><?php endif; ?>
        </div>
        <div class="offer-survey__stars" role="radiogroup" aria-label="<?= $esc($data['title']) ?>">
            <?php for ($i = 1; $i <= 5; $i++): ?>
                <button type="button" class="offer-survey__star<?= $i <= $rating ? ' offer-survey__star_on' : '' ?>" role="radio"
                        aria-checked="<?= $i === $rating ? 'true' : 'false' ?>" aria-label="<?= $i ?> из 5: <?= $esc($labels[$i - 1]) ?>"
                        tabindex="<?= ($rating === 0 ? $i === 1 : $i === $rating) ? '0' : '-1' ?>" data-offer-survey-star="<?= $i ?>">
                    <?= renderIcon('star', 'offer-survey__star-line') ?>
                    <?= renderIcon('star-fill', 'offer-survey__star-fill') ?>
                </button>
            <?php endfor; ?>
        </div>
        <form class="offer-survey__form" method="post" novalidate data-offer-survey-form <?= $rated ? '' : 'hidden' ?>>
            <input type="hidden" name="<?= $esc($data['name']) ?>" value="<?= $rating ?>" data-offer-survey-value>
            <?= Input::drawUIInputsMain(
                className: 'offer-survey__comment',
                placeholder: $data['commentPlaceholder'],
                labelText: $data['commentLabel'],
                labelPos: UIInputsMainLabelPos::Standard,
                theme: $dark ? UIInputsMainTheme::Dark : UIInputsMainTheme::Light,
                icon: 'message-square',
                value: $data['comment'],
                error: $state === 'error' ? $data['error'] : '',
                attributes: ['name' => 'comment', 'autocomplete' => 'off']
            ) ?>
            <div class="offer-survey__actions">
                <?= Button::drawUIButtonsMain(
                    className: 'offer-survey__send',
                    text: $esc($data['sendText']),
                    size: UIButtonsMainSize::Medium,
                    theme: $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light,
                    attributes: ['type' => 'submit']
                ) ?>
                <?= Button::drawUIButtonsMain(
                    className: 'offer-survey__skip',
                    text: $esc($data['skipText']),
                    style: UIButtonsMainStyle::Flat,
                    size: UIButtonsMainSize::Medium,
                    theme: $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light,
                    attributes: ['type' => 'button', 'data-modal-close' => '', 'data-offer-survey-skip' => '']
                ) ?>
            </div>
        </form>
    </div>
    <div class="offer-survey__done" data-offer-survey-done role="status" <?= $sent ? '' : 'hidden' ?>>
        <?= UIMarkerMain::drawUIMarkerMain(className: 'offer-survey__marker', icon: 'check', size: UIMarkerMainSize::ExtraLarge, style: UIMarkerMainStyle::Success, theme: $dark ? UIMarkerMainTheme::Dark : UIMarkerMainTheme::Light) ?>
        <div class="offer-survey__text offer-survey__text_center">
            <p class="offer-survey__title"><?= $esc($data['sentTitle']) ?></p>
            <p class="offer-survey__desc"><?= $esc($data['sentText']) ?></p>
        </div>
    </div>
</div>
