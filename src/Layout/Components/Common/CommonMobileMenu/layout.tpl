<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Common\CommonMobileMenu\Layout as CommonMobileMenu;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\Layout as Contact;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogoAnim\Layout as PartsBrandLogoAnim;
use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;

$id = htmlspecialchars($data['id']);
$items = CommonMobileMenu::getListItems($data['items']);
?>

<div class="mobile-menu <?= htmlspecialchars($data['className']) ?>" id="<?= $id ?>" role="dialog" aria-modal="true"
    aria-label="<?= htmlspecialchars($data['label']) ?>" data-mobile-menu hidden>
    <div class="mobile-menu__panel">
        <div class="mobile-menu__head">
            <?= PartsBrandLogoAnim::drawPartsBrandLogoAnim(
                className: 'mobile-menu__logo',
                href: $data['logoHref'],
                name: $data['logoName'],
                src: $data['logoSrc']
            ) ?>
            <?= Button::drawUIButtonsMain(
                className: 'mobile-menu__close',
                iconLeft: 'close',
                style: UIButtonsMainStyle::Secondary,
                size: UIButtonsMainSize::Medium,
                attributes: ['aria-label' => $data['closeLabel'], 'data-mobile-menu-close' => '']
            ) ?>
        </div>
        <?= UISeparator::drawUISeparator() ?>

        <div class="mobile-menu__body">
            <?php if ($data['geo'] !== ''): ?>
                <div class="mobile-menu__geo"><?= $data['geo'] ?></div>
            <?php endif; ?>

            <?php if ($items): ?>
                <nav class="mobile-menu__nav" aria-label="Основное меню">
                    <ul class="mobile-menu__list">
                        <?php foreach ($items as $i => $item): ?>
                            <li class="mobile-menu__item">
                                <?php if ($item['children']): ?>
                                    <?php $subId = $id . '-sub-' . $i; ?>
                                    <?= Tab::drawUITabsMain(
                                        className: 'mobile-menu__toggle',
                                        text: htmlspecialchars((string)$item['text']),
                                        iconRight: 'chevron-down-sm',
                                        style: UITabsMainStyle::Secondary,
                                        size: UITabsMainSize::Small,
                                        attributes: [
                                            'aria-expanded' => 'false',
                                            'aria-controls' => $subId,
                                            'data-mobile-menu-toggle' => '',
                                        ],
                                        active: !empty($item['active'])
                                    ) ?>
                                    <ul class="mobile-menu__sublist" id="<?= $subId ?>" hidden>
                                        <?php foreach ($item['children'] as $child): ?>
                                            <li class="mobile-menu__item">
                                                <?= Tab::drawUITabsMain(
                                                    text: htmlspecialchars((string)$child['text']),
                                                    link: (string)$child['link'],
                                                    style: UITabsMainStyle::Secondary,
                                                    size: UITabsMainSize::Small,
                                                    active: !empty($child['active'])
                                                ) ?>
                                            </li>
                                        <?php endforeach; ?>
                                    </ul>
                                <?php else: ?>
                                    <?= Tab::drawUITabsMain(
                                        text: htmlspecialchars((string)$item['text']),
                                        link: (string)$item['link'],
                                        style: UITabsMainStyle::Secondary,
                                        size: UITabsMainSize::Small,
                                        active: !empty($item['active'])
                                    ) ?>
                                <?php endif; ?>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                </nav>
            <?php endif; ?>
        </div>

        <div class="mobile-menu__footer">
            <?php if ($data['phone'] !== ''): ?>
                <?= Contact::drawUILinksContact(text: $data['phone'], value: $data['phone'], type: UILinksContactType::Phone, size: UILinksContactSize::Small) ?>
            <?php endif; ?>
            <?php if ($data['email'] !== ''): ?>
                <?= Contact::drawUILinksContact(text: $data['email'], value: $data['email'], type: UILinksContactType::Email, size: UILinksContactSize::Small) ?>
            <?php endif; ?>
            <?php if ($data['socials']): ?>
                <div class="mobile-menu__socials">
                    <?php foreach ($data['socials'] as $network => $href): ?>
                        <?php if ($href !== '' && UIButtonsSocialSmallNetwork::tryFrom((string)$network)): ?>
                            <?= Social::drawUIButtonsSocialSmall(network: UIButtonsSocialSmallNetwork::from((string)$network), href: $href, size: UIButtonsSocialSmallSize::Small) ?>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
            <?php if ($data['buttonText'] !== ''): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'mobile-menu__cta',
                    text: htmlspecialchars($data['buttonText']),
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Medium,
                    attributes: $data['buttonModal'] !== '' ? ['data-modal' => $data['buttonModal']] : []
                ) ?>
            <?php endif; ?>
        </div>
    </div>
</div>
