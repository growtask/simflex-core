<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderLink\PromoHeaderLinkTheme;
use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderLink\Layout as PromoHeaderLink;

$classes = ['header-ticker', "header-ticker-theme_{$data['theme']}", $data['className'] ?? ''];
$attributes = ($data['attributes'] ?? []) + [
    'role' => 'region',
    'aria-label' => $data['label'],
    'style' => '--header-ticker-duration:' . (int)$data['duration'] . 's',
];
$linkTheme = $data['theme'] === 'dark' ? PromoHeaderLinkTheme::Dark : PromoHeaderLinkTheme::Light;
?>
<section class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <div class="header-ticker__track">
        <?php foreach ([false, true] as $copy): ?>
            <ul class="header-ticker__list" <?= $copy ? 'aria-hidden="true" inert' : '' ?>>
                <?php for ($i = 0; $i < $data['repeat']; $i++): ?>
                    <?php foreach ($data['items'] as $item): ?>
                        <li class="header-ticker__item">
                            <?php if ($item['link'] !== ''): ?>
                                <?= PromoHeaderLink::drawPromoHeaderLink(text: $item['text'], link: $item['link'], theme: $linkTheme, className: 'header-ticker__link') ?>
                            <?php else: ?>
                                <span class="header-ticker__text"><?= htmlspecialchars($item['text']) ?></span>
                            <?php endif; ?>
                        </li>
                    <?php endforeach; ?>
                <?php endfor; ?>
            </ul>
        <?php endforeach; ?>
    </div>
</section>
