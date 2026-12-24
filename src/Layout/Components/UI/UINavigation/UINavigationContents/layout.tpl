<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = [
    'navigation-contents',
    "navigation-contents-theme_{$data['theme']}",
    $data['open'] ? 'navigation-contents_open' : '',
    $data['className'] ?? '',
];
$attributes = ($data['attributes'] ?? []) + ['data-navigation-contents' => ''];
?>
<nav class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attributes) ?>>
    <div class="navigation-contents__body">
        <?php if (trim($data['title']) !== ''): ?><p class="navigation-contents__title"><?= $esc($data['title']) ?></p><?php endif; ?>
        <ul class="navigation-contents__links"<?= $data['open'] ? '' : ' hidden' ?>>
            <?php foreach ($data['items'] as $item): ?><li class="navigation-contents__item"><?= $item ?></li><?php endforeach; ?>
        </ul>
        <?= $data['toggle'] ?>
    </div>
</nav>
