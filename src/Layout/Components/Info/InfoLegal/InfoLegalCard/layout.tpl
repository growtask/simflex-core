<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['info-legal-card', "info-legal-card-theme_{$data['theme']}", $data['className']];
?>

<a class="<?= $esc(implode(' ', array_filter($classes))) ?>" href="<?= $esc($data['href']) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?= UIMarkerMain::drawUIMarkerMain(
        className: 'info-legal-card__marker',
        icon: $data['icon'],
        size: UIMarkerMainSize::Medium,
        attributes: ['aria-hidden' => 'true'],
        theme: UIMarkerMainTheme::from($data['theme'])
    ) ?>
    <span class="info-legal-card__text">
        <span class="info-legal-card__title"><?= $esc($data['title']) ?></span>
        <?php if ($data['description'] !== ''): ?>
            <span class="info-legal-card__description"><?= $esc($data['description']) ?></span>
        <?php endif; ?>
        <?php if ($data['date'] !== ''): ?>
            <span class="info-legal-card__date"><?= $esc($data['date']) ?></span>
        <?php endif; ?>
    </span>
    <span class="info-legal-card__arrow" aria-hidden="true">
        <?= renderIcon('arrow-up-right', 'info-legal-card__arrow-static') ?>
        <?= renderIcon('arrow-right', 'info-legal-card__arrow-active') ?>
    </span>
</a>
