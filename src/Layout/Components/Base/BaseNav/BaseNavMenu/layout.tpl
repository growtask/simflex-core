<?php

/** @var array $data */

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenuList\Layout as BaseNavMenuList;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenuList\BaseNavMenuListTheme;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\PartsBrandLogoTheme;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Button\ButtonSocialSmall\ButtonSocialSmallSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonSocialSmall\ButtonSocialSmallTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\Link\LinkContact\Layout as Contact;
use Simflex\Core\Layout\Components\UI\Link\LinkContact\LinkContactSize;
use Simflex\Core\Layout\Components\UI\Link\LinkContact\LinkContactTheme;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainSize;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainStyle;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainTheme;

$theme = $data['theme'];
?>
<div class="nav-menu nav-menu-theme_<?= $theme ?> <?= htmlspecialchars($data['className']) ?>" role="dialog" aria-modal="true"
     aria-label="<?= htmlspecialchars($data['label']) ?>" data-sf-nav-menu>
    <div class="nav-menu__head">
        <?php if ($data['logoHref'] !== ''): ?>
            <?= PartsBrandLogo::drawPartsBrandLogo(theme: PartsBrandLogoTheme::from($theme), href: $data['logoHref']) ?>
        <?php endif; ?>
        <?= Button::drawButtonMain(
            className: 'nav-menu__close',
            icon: 'close',
            style: ButtonMainStyle::Secondary,
            size: ButtonMainSize::Medium,
            theme: ButtonMainTheme::from($theme),
            attributes: ['aria-label' => $data['closeLabel'], 'data-sf-nav-menu-close' => ''],
        ) ?>
    </div>
    <hr class="nav-menu__line">
    <?php if ($data['location'] !== ''): ?>
        <?= Tab::drawTabMain(
            className: 'nav-menu__location',
            text: htmlspecialchars($data['location']),
            iconLeft: 'marker',
            style: TabMainStyle::Soft,
            size: TabMainSize::Medium,
            theme: TabMainTheme::from($theme),
        ) ?>
    <?php endif; ?>
    <?= $data['before'] ?>
    <?= BaseNavMenuList::drawBaseNavMenuList($data['items'], BaseNavMenuListTheme::from($theme), className: 'nav-menu__list') ?>
    <?= $data['after'] ?>
    <?php if ($data['contacts'] !== []): ?>
        <div class="nav-menu__contacts">
            <?php foreach ($data['contacts'] as $contact): ?>
                <?= Contact::drawLinkContact(
                    text: $contact['text'] ?? '',
                    value: $contact['value'],
                    type: $contact['type'],
                    size: LinkContactSize::Small,
                    theme: LinkContactTheme::from($theme),
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
    <?php if ($data['socials'] !== []): ?>
        <div class="nav-menu__socials">
            <?php foreach ($data['socials'] as $social): ?>
                <?= Social::drawButtonSocialSmall(
                    network: $social['network'],
                    href: $social['href'],
                    size: ButtonSocialSmallSize::Medium,
                    theme: ButtonSocialSmallTheme::from($theme),
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
    <?php if ($data['buttonText'] !== ''): ?>
        <?= Button::drawButtonMain(
            className: 'nav-menu__button',
            text: htmlspecialchars($data['buttonText']),
            link: $data['buttonLink'],
            style: ButtonMainStyle::Secondary,
            size: ButtonMainSize::Medium,
            theme: ButtonMainTheme::from($theme),
            attributes: $data['buttonAttributes'],
        ) ?>
    <?php endif; ?>
</div>
