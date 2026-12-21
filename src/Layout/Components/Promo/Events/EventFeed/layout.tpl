<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$isError = $data['state'] === 'error';
$classes = ['event-feed', "event-feed-state_{$data['state']}", "event-feed-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + [
    'data-event-feed' => '',
    'data-state' => $data['state'],
    'role' => 'region',
    'aria-label' => $data['label'],
    'aria-live' => 'polite',
    'aria-busy' => 'false',
];
?>
<section class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="event-feed__content" data-event-feed-content <?= $isError ? 'hidden' : '' ?>><?= $data['content'] ?></div>
    <div class="event-feed__box" data-event-feed-error <?= $isError ? '' : 'hidden' ?>><?= $data['error'] ?></div>
</section>
