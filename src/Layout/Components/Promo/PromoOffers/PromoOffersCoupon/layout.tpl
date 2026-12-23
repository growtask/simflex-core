<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$expired = $data['state'] === 'expired';
$copied = $data['state'] === 'copied';
$classes = ['offer-coupon', "offer-coupon-state_{$data['state']}", "offer-coupon-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-coupon' => ''];
?>
<article class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="offer-coupon__top">
        <span class="offer-coupon__marker" aria-hidden="true"><?= renderIcon($data['icon'], 'offer-coupon__marker-icon') ?></span>
        <div class="offer-coupon__text">
            <?php if ($data['title'] !== ''): ?>
                <p class="offer-coupon__title"><?= $esc($data['title']) ?></p>
            <?php endif; ?>
            <?php if ($data['terms'] !== ''): ?>
                <p class="offer-coupon__terms"><?= $esc($data['terms']) ?></p>
            <?php endif; ?>
        </div>
    </div>
    <?php if ($expired): ?>
        <div class="offer-coupon__code">
            <span class="offer-coupon__value"><?= $esc($data['code']) ?></span>
        </div>
    <?php else: ?>
        <button type="button" class="offer-coupon__code" aria-label="<?= $esc($data['copyLabel']) ?>"
            data-offer-coupon-copy="<?= $esc($data['code']) ?>" data-copied-text="<?= $esc($data['copiedText']) ?>">
            <span class="offer-coupon__value"><?= $esc($data['code']) ?></span>
            <span class="offer-coupon__status" role="status" aria-live="polite"><?= $copied ? $esc($data['copiedText']) : '' ?></span>
            <?= renderIcon('copy', 'offer-coupon__icon offer-coupon__icon_copy') ?>
            <?= renderIcon('check', 'offer-coupon__icon offer-coupon__icon_check') ?>
        </button>
    <?php endif; ?>
</article>
