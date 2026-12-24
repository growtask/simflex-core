<?php

/** @var array $data */

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenuList\Layout as BaseNavMenuList;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenuList\BaseNavMenuListTheme;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\PartsBrandLogoTheme;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\Layout as Contact;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;

$theme = $data['theme'];
?>
<div class="nav-menu nav-menu-theme_<?= $theme ?> <?= htmlspecialchars($data['className']) ?>" role="dialog" aria-modal="true"
     aria-label="<?= htmlspecialchars($data['label']) ?>" data-sf-nav-menu>
    <div class="nav-menu__head">
        <?php if ($data['logoHref'] !== ''): ?>
            <?= PartsBrandLogo::drawPartsBrandLogo(theme: PartsBrandLogoTheme::from($theme), href: $data['logoHref']) ?>
        <?php endif; ?>
        <?= Button::drawUIButtonsMain(
            className: 'nav-menu__close',
            icon: 'close',
            style: UIButtonsMainStyle::Secondary,
            size: UIButtonsMainSize::Medium,
            theme: UIButtonsMainTheme::from($theme),
            attributes: ['aria-label' => $data['closeLabel'], 'data-sf-nav-menu-close' => ''],
        ) ?>
    </div>
    <hr class="nav-menu__line">
    <?php if ($data['location'] !== ''): ?>
        <?= Tab::drawUITabsMain(
            className: 'nav-menu__location',
            text: htmlspecialchars($data['location']),
            iconLeft: 'marker',
            style: UITabsMainStyle::Soft,
            size: UITabsMainSize::Medium,
            theme: UITabsMainTheme::from($theme),
        ) ?>
    <?php endif; ?>
    <?= $data['before'] ?>
    <?= BaseNavMenuList::drawBaseNavMenuList($data['items'], BaseNavMenuListTheme::from($theme), className: 'nav-menu__list') ?>
    <?= $data['after'] ?>
    <?php if ($data['contacts'] !== []): ?>
        <div class="nav-menu__contacts">
            <?php foreach ($data['contacts'] as $contact): ?>
                <?= Contact::drawUILinksContact(
                    text: $contact['text'] ?? '',
                    value: $contact['value'],
                    type: $contact['type'],
                    size: UILinksContactSize::Small,
                    theme: UILinksContactTheme::from($theme),
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
    <?php if ($data['socials'] !== []): ?>
        <div class="nav-menu__socials">
            <?php foreach ($data['socials'] as $social): ?>
                <?= Social::drawUIButtonsSocialSmall(
                    network: $social['network'],
                    href: $social['href'],
                    size: UIButtonsSocialSmallSize::Medium,
                    theme: UIButtonsSocialSmallTheme::from($theme),
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
    <?php if ($data['buttonText'] !== ''): ?>
        <?= Button::drawUIButtonsMain(
            className: 'nav-menu__button',
            text: htmlspecialchars($data['buttonText']),
            link: $data['buttonLink'],
            style: UIButtonsMainStyle::Secondary,
            size: UIButtonsMainSize::Medium,
            theme: UIButtonsMainTheme::from($theme),
            attributes: $data['buttonAttributes'],
        ) ?>
    <?php endif; ?>
</div>
