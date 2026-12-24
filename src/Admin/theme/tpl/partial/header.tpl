<?php

/**
 * Верхняя панель планшета и телефона (компонент макета topbar-mobile): бургер (шторка меню), логотип, аватар
 * (профиль). На десктопе не выводится: крошки и «На сайт» — в page-head, выход — в профиле
 * @var \Simflex\Core\Admin\Page $page
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarSize;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\Layout as Placeholder;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarTheme;
use Simflex\Core\System\Container;

$theme = $page->getTheme();
$user = Container::getUser();
$userName = (string)($user?->name ?: $user?->login);
?>
<header class="topbar topbar-theme_<?= $theme ?>">
    <?= Button::drawUIButtonsMain(
        className: 'topbar__burger',
        icon: 'menu',
        style: UIButtonsMainStyle::Secondary,
        size: UIButtonsMainSize::Small,
        theme: UIButtonsMainTheme::from($theme),
        attributes: [
            'aria-label' => 'Открыть меню',
            'aria-controls' => 'sf-menu',
            'aria-expanded' => 'false',
            'data-sf-menu-open' => '',
        ],
    ) ?>
    <?= $page->drawLogo('topbar__logo', Page::url(''), isHomeLink: true) ?>
    <?php if (($slotsHtml = $page->drawHeadSlots()) !== '') : ?>
        <div class="topbar__slots"><?= $slotsHtml ?></div>
    <?php endif ?>
    <a class="topbar__account" href="<?= Page::url('account') ?>" aria-label="Профиль: <?= htmlspecialchars($userName) ?>">
        <?= Placeholder::drawPartsPlaceholdersAvatar($userName, size: PartsPlaceholdersAvatarSize::Small, theme: PartsPlaceholdersAvatarTheme::from($theme)) ?>
    </a>
</header>
