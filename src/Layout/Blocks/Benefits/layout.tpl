<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<section class="<?= $esc(trim('page-section benefits ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php if ($data['title'] !== ''): ?>
        <h2 class="page-section__title"><?= $esc($data['title']) ?></h2>
    <?php endif; ?>
    <?= $data['list'] ?>
</section>
