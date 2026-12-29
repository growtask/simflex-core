<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<div class="<?= $esc(trim('page-section page-crumbs ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?= $data['crumbs'] ?>
</div>
