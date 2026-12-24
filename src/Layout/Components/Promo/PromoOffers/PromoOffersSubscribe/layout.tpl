<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as PartsPlaceholdersImg;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\Layout as PromoOffersCoupon;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersCoupon\PromoOffersCouponTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Input\InputEmail\Layout as InputEmail;
use Simflex\Core\Layout\Components\UI\Input\InputMain\InputMainTheme;
use Simflex\Core\Layout\Components\UI\Marker\Layout as Marker;
use Simflex\Core\Layout\Components\UI\Marker\MarkerSize;
use Simflex\Core\Layout\Components\UI\Marker\MarkerStyle;
use Simflex\Core\Layout\Components\UI\Marker\MarkerTheme;
use Simflex\Core\Layout\Components\UI\Switch\SwitchCheckbox\Layout as Checkbox;
use Simflex\Core\Layout\Components\UI\Switch\SwitchCheckbox\SwitchCheckboxSize;
use Simflex\Core\Layout\Components\UI\Switch\SwitchCheckbox\SwitchCheckboxTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$dark = $data['theme'] === 'dark';
$state = $data['state'];
$success = $state === 'success';
$sending = $state === 'sending';
$classes = ['offer-subscribe', "offer-subscribe-state_{$state}", "offer-subscribe-style_{$data['style']}", "offer-subscribe-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-subscribe' => '', 'data-state' => $state];
$coupon = $data['coupon'];
$successText = str_replace('%email%', $esc($data['email'] !== '' ? $data['email'] : 'name@example.com'), $esc($data['successText']));
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="offer-subscribe__view" data-offer-subscribe-form-view <?= $success ? 'hidden' : '' ?>>
        <?php /* картинка всегда: без src PartsPlaceholdersImg выводит заглушку */ ?>
            <div class="offer-subscribe__img">
                <?= PartsPlaceholdersImg::drawPartsPlaceholdersImg(src: $data['image'], alt: $data['imageAlt'], imgClass: 'offer-subscribe__pic') ?>
            </div>
        <div class="offer-subscribe__text">
            <p class="offer-subscribe__title"><?= $esc($data['title']) ?></p>
            <?php if ($data['text'] !== ''): ?><p class="offer-subscribe__desc"><?= $esc($data['text']) ?></p><?php endif; ?>
        </div>
        <form class="offer-subscribe__form" method="post" action="<?= $esc($data['action']) ?>" novalidate data-offer-subscribe-form>
            <?= InputEmail::drawInputEmail(
                placeholder: $data['placeholder'],
                theme: $dark ? InputMainTheme::Dark : InputMainTheme::Light,
                value: $data['email'],
                error: $state === 'error' ? $data['error'] : '',
                attributes: ['name' => 'email', 'required' => 'required', 'autocomplete' => 'email'] + ($sending ? ['readonly' => 'readonly'] : []),
                className: 'offer-subscribe__email'
            ) ?>
            <?= Checkbox::drawSwitchCheckbox(
                className: 'offer-subscribe__consent',
                text: $data['consentText'],
                size: SwitchCheckboxSize::Medium,
                theme: $dark ? SwitchCheckboxTheme::Dark : SwitchCheckboxTheme::Light,
                attributes: ['name' => 'consent', 'value' => '1', 'required' => 'required']
            ) ?>
            <p class="offer-subscribe__consent-error" role="alert" data-offer-subscribe-consent-error hidden><?= $esc($data['consentError']) ?></p>
            <?= Button::drawButtonMain(
                className: 'offer-subscribe__submit',
                text: $esc($data['buttonText']),
                style: ButtonMainStyle::Primary,
                size: ButtonMainSize::Medium,
                theme: $dark ? ButtonMainTheme::Dark : ButtonMainTheme::Light,
                load: $sending,
                attributes: ['type' => 'submit']
            ) ?>
            <?php if ($data['note'] !== ''): ?><p class="offer-subscribe__note"><?= $esc($data['note']) ?></p><?php endif; ?>
        </form>
    </div>
    <div class="offer-subscribe__result" data-offer-subscribe-result role="status" <?= $success ? '' : 'hidden' ?>>
        <?= Marker::drawMarker(className: 'offer-subscribe__marker', icon: 'check', size: MarkerSize::ExtraLarge, style: MarkerStyle::Success, theme: $dark ? MarkerTheme::Dark : MarkerTheme::Light) ?>
        <div class="offer-subscribe__text offer-subscribe__text_center">
            <p class="offer-subscribe__title"><?= $esc($data['successTitle']) ?></p>
            <p class="offer-subscribe__desc" data-offer-subscribe-success-text data-template="<?= $esc($data['successText']) ?>"><?= $successText ?></p>
        </div>
        <?php if (!empty($coupon['code'])): ?>
            <?= PromoOffersCoupon::drawPromoOffersCoupon(
                code: (string)$coupon['code'],
                title: (string)($coupon['title'] ?? ''),
                terms: (string)($coupon['terms'] ?? ''),
                theme: $dark ? PromoOffersCouponTheme::Dark : PromoOffersCouponTheme::Light,
                className: 'offer-subscribe__coupon'
            ) ?>
        <?php endif; ?>
    </div>
</div>
