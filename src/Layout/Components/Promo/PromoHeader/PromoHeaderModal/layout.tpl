<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$classes = ['header-modal', "header-modal-theme_{$data['theme']}", $data['className'] ?? ''];
$hasText = $data['title'] !== '' || $data['text'] !== '';
$hasButton = $data['buttonText'] !== '' && $data['buttonLink'] !== '';
?>
<div class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($data['attributes'] ?? []) ?>>
    <?php if ($hasText): ?>
        <div class="header-modal__text">
            <?php if ($data['title'] !== ''): ?>
                <p class="header-modal__title"><?= htmlspecialchars($data['title']) ?></p>
            <?php endif; ?>
            <?php if ($data['text'] !== ''): ?>
                <p class="header-modal__desc"><?= htmlspecialchars($data['text']) ?></p>
            <?php endif; ?>
        </div>
    <?php endif; ?>
    <?php if ($hasButton): ?>
        <?= Button::drawUIButtonsMain(
            className: 'header-modal__button',
            text: htmlspecialchars($data['buttonText']),
            link: $data['buttonLink'],
            style: UIButtonsMainStyle::Primary,
            size: UIButtonsMainSize::Medium,
            theme: UIButtonsMainTheme::from($data['theme'])
        ) ?>
    <?php endif; ?>
</div>
