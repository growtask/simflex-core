<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Promo\Header\HeaderLink\HeaderLinkTheme;
use Simflex\Core\Layout\Components\Promo\Header\HeaderLink\Layout as HeaderLink;

$classes = ['header-ticker', "header-ticker-theme_{$data['theme']}", $data['className'] ?? ''];
$attributes = ($data['attributes'] ?? []) + [
    'role' => 'region',
    'aria-label' => $data['label'],
    'style' => '--header-ticker-duration:' . (int)$data['duration'] . 's',
];
$linkTheme = $data['theme'] === 'dark' ? HeaderLinkTheme::Dark : HeaderLinkTheme::Light;
?>
<section class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <div class="header-ticker__track">
        <?php foreach ([false, true] as $copy): ?>
            <ul class="header-ticker__list" <?= $copy ? 'aria-hidden="true" inert' : '' ?>>
                <?php for ($i = 0; $i < $data['repeat']; $i++): ?>
                    <?php foreach ($data['items'] as $item): ?>
                        <li class="header-ticker__item">
                            <?php if ($item['link'] !== ''): ?>
                                <?= HeaderLink::drawHeaderLink(text: $item['text'], link: $item['link'], theme: $linkTheme, className: 'header-ticker__link') ?>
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
