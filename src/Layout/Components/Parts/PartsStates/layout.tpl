<?php

/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;

$classes = ['states', "states-{$data['style']}", "states-theme_{$data['theme']}", $data['className']];
$attributes = $data['attributes'];
if ($data['role'] !== '') {
    $attributes['role'] ??= $data['role'];
}
if ($data['style'] === 'load') {
    $attributes['aria-busy'] ??= 'true';
}
?>
<div class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <div class="states__container">
        <?= UIMarkerMain::drawUIMarkerMain(
            className: 'states__marker',
            icon: $data['icon'] ?? '',
            size: UIMarkerMainSize::ExtraLarge,
            style: $data['markerStyle'],
            theme: UIMarkerMainTheme::from($data['theme']),
        ) ?>
        <div class="states__text">
            <<?= $data['titleTag'] ?> class="states__title"><?= htmlspecialchars($data['title']) ?></<?= $data['titleTag'] ?>>
            <?php if ($data['text'] !== ''): ?>
                <p class="states__desc"><?= htmlspecialchars($data['text']) ?></p>
            <?php endif; ?>
        </div>
        <?php if ($data['buttons']): ?>
            <div class="states__buttons">
                <?php if ($data['secondaryButton']): ?>
                    <?= Button::drawUIButtonsMain(
                        className: 'states__button',
                        text: $data['secondaryText'],
                        link: $data['secondaryLink'],
                        style: UIButtonsMainStyle::Secondary,
                        theme: UIButtonsMainTheme::from($data['theme']),
                        attributes: $data['secondaryAttributes'],
                    ) ?>
                <?php endif; ?>
                <?= Button::drawUIButtonsMain(
                    className: 'states__button',
                    text: $data['primaryText'],
                    link: $data['primaryLink'],
                    style: UIButtonsMainStyle::Primary,
                    theme: UIButtonsMainTheme::from($data['theme']),
                    attributes: $data['primaryAttributes'],
                ) ?>
            </div>
        <?php endif; ?>
    </div>
</div>
