<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<div class="<?= $esc(trim('page-section page-pagination ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?= $data['line'] ?>
    <?= $data['pagination'] ?>
</div>
