<?php
/** @var array $data */

$classes = ['header-link', "header-link-theme_{$data['theme']}", $data['className'] ?? ''];
$tag = $data['link'] !== '' ? 'a' : 'span';
$attributes = ($data['attributes'] ?? []) + ($tag === 'a' ? ['href' => $data['link']] : []);
?>
<<?= $tag ?> class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <span class="header-link__text"><?= htmlspecialchars($data['text']) ?></span>
</<?= $tag ?>>
