<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['offer-float', "offer-float-theme_{$data['theme']}", $data['inline'] ? 'offer-float_inline' : '', $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-float' => '', 'data-show-after' => (string)$data['showAfter']];
$chatAttrs = $data['chatAttributes'] + ['aria-label' => $data['chatLabel'], 'title' => $data['chatLabel']];
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <?php if ($data['chat']): ?>
        <?php if ($data['chatLink'] !== ''): ?>
            <a class="offer-float__button offer-float__button_chat" href="<?= $esc($data['chatLink']) ?>" <?= buildAttrs($chatAttrs) ?>><?= renderIcon('messages-circle', 'offer-float__icon') ?></a>
        <?php else: ?>
            <button type="button" class="offer-float__button offer-float__button_chat" <?= buildAttrs($chatAttrs) ?>><?= renderIcon('messages-circle', 'offer-float__icon') ?></button>
        <?php endif; ?>
    <?php endif; ?>
    <?php if ($data['call']): ?>
        <a class="offer-float__button offer-float__button_call" href="<?= $esc($data['callLink']) ?>" aria-label="<?= $esc($data['callLabel']) ?>" title="<?= $esc($data['callLabel']) ?>"><?= renderIcon('phone', 'offer-float__icon') ?></a>
    <?php endif; ?>
    <?php if ($data['top']): ?>
        <button type="button" class="offer-float__button offer-float__button_top" aria-label="<?= $esc($data['topLabel']) ?>" title="<?= $esc($data['topLabel']) ?>" data-offer-float-top <?= $data['inline'] ? '' : 'hidden' ?>><?= renderIcon('chevron-m-up', 'offer-float__icon') ?></button>
    <?php endif; ?>
</div>
