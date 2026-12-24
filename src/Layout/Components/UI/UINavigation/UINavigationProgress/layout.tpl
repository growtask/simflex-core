<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['navigation-progress', "navigation-progress-theme_{$data['theme']}", $data['fixed'] ? 'navigation-progress_fixed' : '', $data['className']];
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes']) ?>><?= $data['bar'] ?></div>
