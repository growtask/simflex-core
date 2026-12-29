<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<section class="<?= $esc(trim('page-section page-state ' . $data['className'])) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?= $data['state'] ?>
</section>
