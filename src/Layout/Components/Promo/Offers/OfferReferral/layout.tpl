<?php
/** @var array $data */

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$copied = $data['state'] === 'copied';
$classes = ['offer-referral', "offer-referral-state_{$data['state']}", "offer-referral-style_{$data['style']}", "offer-referral-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-referral' => ''];
$url = preg_match('~^https?://~i', $data['link']) ? $data['link'] : 'https://' . $data['link'];
$message = str_replace('%link%', $url, $data['shareText']);
$stats = array_slice(array_values($data['stats']), 0, 2);
?>
<article class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?> data-link="<?= $esc($url) ?>" data-message="<?= $esc($message) ?>">
    <div class="offer-referral__top">
        <span class="offer-referral__marker" aria-hidden="true"><?= renderIcon('gift', 'offer-referral__marker-icon') ?></span>
        <div class="offer-referral__text">
            <p class="offer-referral__title"><?= $esc($data['title']) ?></p>
            <?php if ($data['text'] !== ''): ?><p class="offer-referral__desc"><?= $esc($data['text']) ?></p><?php endif; ?>
        </div>
        <?php if ($data['closable']): ?>
            <button type="button" class="offer-referral__close" aria-label="<?= $esc($data['closeLabel']) ?>" data-offer-referral-close>
                <?= renderIcon('close', 'offer-referral__close-icon') ?>
            </button>
        <?php endif; ?>
    </div>
    <button type="button" class="offer-referral__link" aria-label="<?= $esc($data['copyLabel']) ?>" data-offer-referral-copy>
        <span class="offer-referral__url"><?= $esc($data['link']) ?></span>
        <span class="offer-referral__status" role="status" aria-live="polite" data-copied-text="<?= $esc($data['copiedText']) ?>"><?= $copied ? $esc($data['copiedText']) : '' ?></span>
        <?= renderIcon('copy', 'offer-referral__icon offer-referral__icon_copy') ?>
        <?= renderIcon('check', 'offer-referral__icon offer-referral__icon_check') ?>
    </button>
    <div class="offer-referral__share">
        <a class="offer-referral__share-btn" href="mailto:?body=<?= rawurlencode($message) ?>" aria-label="Отправить по почте" data-offer-referral-share="mail"><?= renderIcon('mail', 'offer-referral__share-icon') ?></a>
        <a class="offer-referral__share-btn" href="sms:?&body=<?= rawurlencode($message) ?>" aria-label="Отправить сообщением" data-offer-referral-share="message"><?= renderIcon('send', 'offer-referral__share-icon') ?></a>
        <button type="button" class="offer-referral__share-btn" aria-label="<?= $esc($data['copyLabel']) ?>" data-offer-referral-share="link"><?= renderIcon('link', 'offer-referral__share-icon') ?></button>
    </div>
    <?php if ($stats): ?>
        <div class="offer-referral__stats">
            <?php foreach ($stats as $stat): ?>
                <div class="offer-referral__stat">
                    <span class="offer-referral__value"><?= $esc($stat['value'] ?? '') ?></span>
                    <span class="offer-referral__label"><?= $esc($stat['label'] ?? '') ?></span>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</article>
