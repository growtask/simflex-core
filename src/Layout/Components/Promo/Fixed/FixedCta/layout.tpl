<?php
/** @var array $data */

$classes = ['fixed-cta', "fixed-cta-theme_{$data['theme']}", $data['className'] ?? ''];
$isLink = $data['link'] !== '';
$tag = $isLink ? 'a' : 'button';
$attributes = ($data['attributes'] ?? []) + ($isLink ? ['href' => $data['link']] : ['type' => 'button']);
?>
<<?= $tag ?> class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <span class="fixed-cta__marker" aria-hidden="true"><?= renderIcon($data['icon'], 'fixed-cta__icon') ?></span>
    <span class="fixed-cta__text"><?= htmlspecialchars($data['text']) ?></span>
    <?= renderIcon('chevron-m-right', 'fixed-cta__arrow') ?>
</<?= $tag ?>>
