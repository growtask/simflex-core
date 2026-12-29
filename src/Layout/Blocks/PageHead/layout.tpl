<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<header class="<?= $esc(trim('page-section page-head ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php if ($data['back'] !== ''): ?>
        <div class="page-head__back"><?= $data['back'] ?></div>
    <?php endif; ?>
    <div class="page-head__name">
        <h1 class="page-head__title"><?= $esc($data['title']) ?></h1>
        <?= $data['badge'] ?>
    </div>
    <?php if ($data['aside'] !== ''): ?>
        <div class="page-head__aside"><?= $data['aside'] ?></div>
    <?php endif; ?>
</header>
