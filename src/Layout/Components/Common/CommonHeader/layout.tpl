<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Common\CommonHeader\Layout as CommonHeader;
use Simflex\Core\Layout\Components\Common\CommonMobileMenu\Layout as CommonMobileMenu;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactStyle;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\Layout as Contact;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogoAnim\Layout as PartsBrandLogoAnim;
use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallSize;

$headerClasses = ['header', $data['className'] ?? ''];
$hasCta = $data['buttonText'] !== '';
$ctaAttrs = $data['buttonModal'] !== '' ? ['data-modal' => $data['buttonModal']] : [];

/**
 * Полоса шапки: top, bottom и line. Закреплённая копия отличается префиксом идентификаторов подменю и не содержит слот $geo (чтобы элемент пакета не дублировался)
 */
$drawBar = function (string $idPrefix, bool $fixed) use ($data, $hasCta, $ctaAttrs): string {
    ob_start();
    ?>
    <div class="header__bar">
        <div class="header__top">
            <div class="header__container header__top-container">
                <?= PartsBrandLogoAnim::drawPartsBrandLogoAnim(
                    className: 'header__logo',
                    href: $data['logoHref'],
                    name: $data['logoName'],
                    src: $data['logoSrc']
                ) ?>
                <?php if ($hasCta): ?>
                    <?= Button::drawUIButtonsMain(
                        className: 'header__cta header__cta_top',
                        text: htmlspecialchars($data['buttonText']),
                        style: UIButtonsMainStyle::Secondary,
                        size: UIButtonsMainSize::Small,
                        attributes: $ctaAttrs
                    ) ?>
                <?php endif; ?>
                <?= Button::drawUIButtonsMain(
                    className: 'header__burger',
                    iconLeft: 'menu-2-line',
                    style: UIButtonsMainStyle::Gray,
                    size: UIButtonsMainSize::Medium,
                    attributes: [
                        'aria-label' => 'Открыть меню',
                        'aria-haspopup' => 'dialog',
                        'aria-controls' => $data['mobileMenuId'],
                        'aria-expanded' => 'false',
                        'data-mobile-menu-open' => $data['mobileMenuId'],
                    ]
                ) ?>
            </div>
        </div>
        <div class="header__bottom">
            <div class="header__container header__bottom-container">
                <?php if ($data['geo'] !== '' && !$fixed): ?>
                    <div class="header__geo"><?= $data['geo'] ?></div>
                <?php endif; ?>
                <?= CommonHeader::drawNav($data['items'], $idPrefix, 'header__nav') ?>
                <div class="header__right">
                    <?php if ($data['socials']): ?>
                        <div class="header__socials">
                            <?php foreach ($data['socials'] as $network => $href): ?>
                                <?php if ($href !== '' && UIButtonsSocialSmallNetwork::tryFrom((string)$network)): ?>
                                    <?= Social::drawUIButtonsSocialSmall(
                                        network: UIButtonsSocialSmallNetwork::from((string)$network),
                                        href: $href,
                                        size: UIButtonsSocialSmallSize::Small
                                    ) ?>
                                <?php endif; ?>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                    <?php if ($data['phone'] !== '' || $data['email'] !== ''): ?>
                        <div class="header__contacts">
                            <?php if ($data['phone'] !== ''): ?>
                                <?= Contact::drawUILinksContact(
                                    text: $data['phone'],
                                    value: $data['phone'],
                                    type: UILinksContactType::Phone,
                                    style: UILinksContactStyle::Filled,
                                    size: UILinksContactSize::ExtraSmall
                                ) ?>
                            <?php endif; ?>
                            <?php if ($data['email'] !== ''): ?>
                                <?= Contact::drawUILinksContact(
                                    text: $data['email'],
                                    value: $data['email'],
                                    type: UILinksContactType::Email,
                                    style: UILinksContactStyle::Filled,
                                    size: UILinksContactSize::ExtraSmall
                                ) ?>
                            <?php endif; ?>
                        </div>
                    <?php endif; ?>
                    <?php if ($hasCta): ?>
                        <?= Button::drawUIButtonsMain(
                            className: 'header__cta',
                            text: htmlspecialchars($data['buttonText']),
                            style: UIButtonsMainStyle::Secondary,
                            size: UIButtonsMainSize::Small,
                            attributes: $ctaAttrs
                        ) ?>
                    <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="header__line">
            <div class="header__container">
                <?= UISeparator::drawUISeparator() ?>
            </div>
        </div>
    </div>
    <?php
    return (string)ob_get_clean();
};
?>

<header class="<?= htmlspecialchars(trim(implode(' ', $headerClasses))) ?>" <?= buildAttrs($data['attributes'] ?? []) ?>>
    <?= $data['banner'] ?>
    <?= $drawBar('header-nav', false) ?>
</header>

<?php // Закреплённая копия: вне потока (position: fixed), поэтому вёрстка не сдвигается; скрыта и недоступна, пока не показана ?>
<div class="header header--fixed" data-header-fixed aria-hidden="true" inert>
    <?= $drawBar('header-fixed-nav', true) ?>
</div>

<?= CommonMobileMenu::drawCommonMobileMenu(
    id: $data['mobileMenuId'],
    items: $data['items'],
    logoName: $data['logoName'],
    logoSrc: $data['logoSrc'],
    logoHref: $data['logoHref'],
    phone: $data['phone'],
    email: $data['email'],
    socials: $data['socials'],
    buttonText: $data['buttonText'],
    buttonModal: $data['buttonModal'],
    geo: $data['geo']
) ?>
