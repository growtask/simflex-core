<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Input\InputMain\InputMainLabelPos;
use Simflex\Core\Layout\Components\UI\Input\InputMain\InputMainTheme;
use Simflex\Core\Layout\Components\UI\Input\InputMain\Layout as Input;
use Simflex\Core\Layout\Components\UI\Marker\Layout as Marker;
use Simflex\Core\Layout\Components\UI\Marker\MarkerSize;
use Simflex\Core\Layout\Components\UI\Marker\MarkerStyle;
use Simflex\Core\Layout\Components\UI\Marker\MarkerTheme;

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
            <?= Input::drawInputMain(
                className: 'offer-survey__comment',
                placeholder: $data['commentPlaceholder'],
                labelText: $data['commentLabel'],
                labelPos: InputMainLabelPos::Standard,
                theme: $dark ? InputMainTheme::Dark : InputMainTheme::Light,
                icon: 'message-square',
                value: $data['comment'],
                error: $state === 'error' ? $data['error'] : '',
                attributes: ['name' => 'comment', 'autocomplete' => 'off']
            ) ?>
            <div class="offer-survey__actions">
                <?= Button::drawButtonMain(
                    className: 'offer-survey__send',
                    text: $esc($data['sendText']),
                    size: ButtonMainSize::Medium,
                    theme: $dark ? ButtonMainTheme::Dark : ButtonMainTheme::Light,
                    attributes: ['type' => 'submit']
                ) ?>
                <?= Button::drawButtonMain(
                    className: 'offer-survey__skip',
                    text: $esc($data['skipText']),
                    style: ButtonMainStyle::Flat,
                    size: ButtonMainSize::Medium,
                    theme: $dark ? ButtonMainTheme::Dark : ButtonMainTheme::Light,
                    attributes: ['type' => 'button', 'data-modal-close' => '', 'data-offer-survey-skip' => '']
                ) ?>
            </div>
        </form>
    </div>
    <div class="offer-survey__done" data-offer-survey-done role="status" <?= $sent ? '' : 'hidden' ?>>
        <?= Marker::drawMarker(className: 'offer-survey__marker', icon: 'check', size: MarkerSize::ExtraLarge, style: MarkerStyle::Success, theme: $dark ? MarkerTheme::Dark : MarkerTheme::Light) ?>
        <div class="offer-survey__text offer-survey__text_center">
            <p class="offer-survey__title"><?= $esc($data['sentTitle']) ?></p>
            <p class="offer-survey__desc"><?= $esc($data['sentText']) ?></p>
        </div>
    </div>
</div>
