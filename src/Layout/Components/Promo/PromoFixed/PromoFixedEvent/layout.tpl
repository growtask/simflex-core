<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as PartsPlaceholdersImg;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['fixed-event', "fixed-event-kind_{$data['kind']}", "fixed-event-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-fixed-event' => $data['kind']];
if ($data['id'] !== '') {
    $attrs['data-event-id'] = $data['id'];
}
if ($data['unread']) {
    $attrs['data-unread'] = '';
}
$dark = $data['theme'] === 'dark';
$buttonTheme = $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light;
?>
<article class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <?php if ($data['image'] !== ''): ?>
        <div class="fixed-event__img">
            <?= PartsPlaceholdersImg::drawPartsPlaceholdersImg(src: $data['image'], alt: $data['imageAlt'], imgClass: 'fixed-event__pic', attributes: ['loading' => 'lazy']) ?>
        </div>
    <?php endif; ?>
    <div class="fixed-event__head">
        <span class="fixed-event__marker" aria-hidden="true"><?= renderIcon($data['icon'], 'fixed-event__icon') ?></span>
        <div class="fixed-event__meta">
            <span class="fixed-event__label"><?= $esc($data['label']) ?></span>
            <?php if ($data['time'] !== ''): ?>
                <span class="fixed-event__time"><?= $esc($data['time']) ?></span>
            <?php endif; ?>
        </div>
        <?php if ($data['unread']): ?>
            <span class="fixed-event__unread" role="img" aria-label="Не прочитано"></span>
        <?php endif; ?>
        <?php if ($data['close']): ?>
            <?= ButtonIcon::drawUIButtonsIconSmall(
                icon: 'close',
                label: $data['closeLabel'],
                className: 'fixed-event__close',
                theme: $dark ? UIButtonsIconSmallTheme::Dark : UIButtonsIconSmallTheme::Light,
                attributes: ['data-fixed-event-close' => '']
            ) ?>
        <?php endif; ?>
    </div>
    <p class="fixed-event__title">
        <?php if ($data['link'] !== ''): ?>
            <a class="fixed-event__link" href="<?= $esc($data['link']) ?>" data-fixed-event-link><?= $esc($data['title']) ?></a>
        <?php else: ?>
            <?= $esc($data['title']) ?>
        <?php endif; ?>
    </p>
    <?php if ($data['text'] !== ''): ?>
        <p class="fixed-event__text"><?= $esc($data['text']) ?></p>
    <?php endif; ?>
    <?php if ($data['actions']): ?>
        <div class="fixed-event__actions">
            <?php foreach ($data['actions'] as $i => $action): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'fixed-event__action',
                    text: $esc($action['text']),
                    link: (string)($action['link'] ?? ''),
                    style: $i === 0 ? UIButtonsMainStyle::Primary : UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Small,
                    theme: $buttonTheme,
                    attributes: ($action['attributes'] ?? []) + ($i === 0 ? ['data-fixed-event-link' => ''] : [])
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</article>
