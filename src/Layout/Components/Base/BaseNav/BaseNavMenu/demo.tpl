<?php

/**
 * Демо BaseNavMenu: полное меню, с раскрытым подменю, без города, контактов, соцсетей и кнопки (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenu\Layout as BaseNavMenu;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenu\BaseNavMenuTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;

$theme = BaseNavMenuTheme::from($theme);
$items = static fn(bool $open): array => [
    ['text' => 'Каталог', 'link' => '#catalog', 'current' => true],
    ['text' => 'Акции', 'link' => '#sale'],
    ['text' => 'Информация', 'open' => $open, 'children' => [
        ['text' => 'О компании', 'link' => '#about'],
        ['text' => 'Доставка и оплата', 'link' => '#delivery'],
    ]],
];
$contacts = [
    ['type' => UILinksContactType::Phone, 'value' => '+7 (800) 555-35-35'],
    ['type' => UILinksContactType::Email, 'value' => 'info@example.com'],
];
$socials = [
    ['network' => UIButtonsSocialSmallNetwork::Telegram, 'href' => '#telegram'],
    ['network' => UIButtonsSocialSmallNetwork::Vkontakte, 'href' => '#vk'],
];

?>
<h3 class="ui-showcase__subtitle ui-m">Полное меню</h3>
<div class="ui-showcase__row">
    <?= BaseNavMenu::drawBaseNavMenu(
        $items(false),
        location: 'Москва',
        contacts: $contacts,
        socials: $socials,
        buttonText: 'Связаться с нами',
        buttonLink: '#contacts',
        theme: $theme,
    ) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Подменю раскрыто</h3>
<div class="ui-showcase__row">
    <?= BaseNavMenu::drawBaseNavMenu($items(true), location: 'Москва', theme: $theme) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Без города, контактов, соцсетей и кнопки</h3>
<div class="ui-showcase__row">
    <?= BaseNavMenu::drawBaseNavMenu($items(false), theme: $theme) ?>
</div>
