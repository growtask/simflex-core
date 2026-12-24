<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as PartsPlaceholdersImg;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\Layout as PromoOffersCoupon;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\PromoOffersCouponTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$dark = $data['theme'] === 'dark';
$buttonTheme = $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light;
$classes = ['offer-exit', "offer-exit-style_{$data['style']}", "offer-exit-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-exit' => ''];
if ($data['modalId'] !== '') {
    $attrs['data-offer-exit-modal'] = $data['modalId'];
    $attrs['data-offer-exit-delay'] = (string)max(0, (int)$data['delay']);
}
$coupon = $data['coupon'];
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="offer-exit__img">
        <?= PartsPlaceholdersImg::drawPartsPlaceholdersImg(src: $data['image'], alt: $data['imageAlt'], imgClass: 'offer-exit__pic') ?>
    </div>
    <div class="offer-exit__text">
        <p class="offer-exit__title"><?= $esc($data['title']) ?></p>
        <?php if ($data['text'] !== ''): ?><p class="offer-exit__desc"><?= $esc($data['text']) ?></p><?php endif; ?>
    </div>
    <?php if (!empty($coupon['code'])): ?>
        <?= PromoOffersCoupon::drawPromoOffersCoupon(
            code: (string)$coupon['code'],
            title: (string)($coupon['title'] ?? ''),
            terms: (string)($coupon['terms'] ?? ''),
            theme: $dark ? PromoOffersCouponTheme::Dark : PromoOffersCouponTheme::Light,
            className: 'offer-exit__coupon'
        ) ?>
    <?php endif; ?>
    <div class="offer-exit__actions">
        <?= Button::drawUIButtonsMain(
            className: 'offer-exit__use',
            text: $esc($data['useText']),
            link: $data['useLink'],
            size: UIButtonsMainSize::Medium,
            theme: $buttonTheme,
            attributes: ['data-offer-exit-use' => ''] + ($data['useLink'] === '' ? ['type' => 'button', 'data-modal-close' => ''] : [])
        ) ?>
        <?= Button::drawUIButtonsMain(
            className: 'offer-exit__decline',
            text: $esc($data['declineText']),
            style: UIButtonsMainStyle::Flat,
            size: UIButtonsMainSize::Medium,
            theme: $buttonTheme,
            attributes: ['type' => 'button', 'data-modal-close' => '', 'data-offer-exit-decline' => '']
        ) ?>
    </div>
</div>
