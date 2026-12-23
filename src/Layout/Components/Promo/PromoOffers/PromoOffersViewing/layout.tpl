<?php
/** @var array $data */

$classes = ['offer-viewing', "offer-viewing-theme_{$data['theme']}", $data['className'] ?? ''];
?>
<span class="<?= htmlspecialchars(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes'] ?? []) ?>>
    <?= renderIcon('eye', 'offer-viewing__icon') ?>
    <span class="offer-viewing__text"><?= htmlspecialchars($data['label']) ?></span>
</span>
