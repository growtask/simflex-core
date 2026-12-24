<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as PartsPlaceholdersImg;
use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\ButtonIconSmallTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$dark = $data['theme'] === 'dark';
$card = $data['style'] === 'card';
$classes = ['offer-app', "offer-app-style_{$data['style']}", "offer-app-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-app' => ''];
if ($data['remember']) {
    $attrs['data-remember'] = '';
}
$icon = $data['iconSrc'] !== ''
    ? '<img class="offer-app__icon-img" src="' . $esc($data['iconSrc']) . '" alt="">'
    : renderIcon('smartphone', 'offer-app__icon-img');
$close = ButtonIcon::drawButtonIconSmall(
    icon: 'close',
    label: $data['closeLabel'],
    className: 'offer-app__close',
    theme: $dark ? ButtonIconSmallTheme::Dark : ButtonIconSmallTheme::Light,
    attributes: ['data-offer-app-close' => '']
);
$install = Button::drawButtonMain(
    className: 'offer-app__install',
    text: $esc($data['installText']),
    link: $data['installLink'],
    style: ButtonMainStyle::Primary,
    size: $card ? ButtonMainSize::Medium : ButtonMainSize::Small,
    theme: $dark ? ButtonMainTheme::Dark : ButtonMainTheme::Light
);
?>
<aside class="<?= $esc(implode(' ', array_filter($classes))) ?>" aria-label="<?= $esc($data['title']) ?>" <?= buildAttrs($attrs) ?>>
    <?php if ($card): ?>
        <div class="offer-app__top">
            <span class="offer-app__icon" aria-hidden="true"><?= $icon ?></span>
            <div class="offer-app__text">
                <p class="offer-app__title"><?= $esc($data['title']) ?></p>
                <?php if ($data['sub'] !== ''): ?><p class="offer-app__desc"><?= $esc($data['sub']) ?></p><?php endif; ?>
            </div>
            <?= $close ?>
        </div>
        <div class="offer-app__qr">
            <div class="offer-app__qr-code">
                <?= PartsPlaceholdersImg::drawPartsPlaceholdersImg(src: $data['qr'], alt: '', imgClass: 'offer-app__qr-img') ?>
            </div>
            <p class="offer-app__qr-text"><?= $esc($data['qrText']) ?></p>
        </div>
        <?= $install ?>
    <?php else: ?>
        <span class="offer-app__icon" aria-hidden="true"><?= $icon ?></span>
        <div class="offer-app__text">
            <p class="offer-app__title"><?= $esc($data['title']) ?></p>
            <?php if ($data['sub'] !== ''): ?><p class="offer-app__sub"><?= $esc($data['sub']) ?></p><?php endif; ?>
        </div>
        <?= $install ?>
        <?= $close ?>
    <?php endif; ?>
</aside>
