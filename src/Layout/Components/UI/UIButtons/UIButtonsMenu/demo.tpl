<?php

/**
 * Демо UIButtonsMenu: расположение × размеры × стили, с иконкой и бейджем, без подписи, без иконки
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu\UIButtonsMenuDirection;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu\UIButtonsMenuSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu\UIButtonsMenuStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu\UIButtonsMenuTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu\Layout as UIButtonsMenu;

$menuTheme = UIButtonsMenuTheme::from($theme);

?>
<?php foreach (UIButtonsMenuDirection::cases() as $direction): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $direction->name ?></h3>
    <?php foreach (UIButtonsMenuSize::cases() as $size): ?>
        <div class="ui-showcase__row">
            <?php foreach (UIButtonsMenuStyle::cases() as $style): ?>
                <?= UIButtonsMenu::drawUIButtonsMenu(
                    text: $style->name,
                    icon: 'check',
                    link: '#menu',
                    style: $style,
                    size: $size,
                    theme: $menuTheme,
                    direction: $direction,
                ) ?>
                <?= UIButtonsMenu::drawUIButtonsMenu(
                    text: 'С бейджем',
                    icon: 'check',
                    link: '#menu',
                    badge: '5',
                    style: $style,
                    size: $size,
                    theme: $menuTheme,
                    direction: $direction,
                ) ?>
                <?= UIButtonsMenu::drawUIButtonsMenu(
                    icon: 'check',
                    link: '#menu',
                    badge: '5',
                    style: $style,
                    size: $size,
                    theme: $menuTheme,
                    direction: $direction,
                ) ?>
                <?= UIButtonsMenu::drawUIButtonsMenu(
                    text: 'Без иконки',
                    link: '#menu',
                    icon: '',
                    style: $style,
                    size: $size,
                    theme: $menuTheme,
                    direction: $direction,
                ) ?>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
<h3 class="ui-showcase__subtitle ui-m">Недоступная</h3>
<div class="ui-showcase__row">
    <?php foreach (UIButtonsMenuStyle::cases() as $style): ?>
        <?= UIButtonsMenu::drawUIButtonsMenu(text: 'Недоступна', icon: 'check', style: $style, theme: $menuTheme, attributes: ['disabled' => 'disabled']) ?>
    <?php endforeach; ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Бейдж (SfUi.menuBadge): появляется пружиной от угла, уходит быстрее</h3>
<div class="ui-showcase__row" id="ui-menu-badge-<?= $theme ?>">
    <?= UIButtonsMenu::drawUIButtonsMenu(text: 'Корзина', icon: 'check', theme: $menuTheme) ?>
    <?= Button::drawUIButtonsMain(text: 'Бейдж', style: UIButtonsMainStyle::Gray, size: UIButtonsMainSize::ExtraSmall, theme: UIButtonsMainTheme::from($theme), attributes: ['onclick' => 'var b=document.querySelector(\'#ui-menu-badge-' . $theme . ' .btn-menu\'); var n=b.querySelector(\'.btn-menu__badge:not([data-sf-leaving])\'); SfUi.menuBadge(b, n ? \'\' : \'3\')']) ?>
    <?= Button::drawUIButtonsMain(text: '+1', style: UIButtonsMainStyle::Flat, size: UIButtonsMainSize::ExtraSmall, theme: UIButtonsMainTheme::from($theme), attributes: ['onclick' => 'var b=document.querySelector(\'#ui-menu-badge-' . $theme . ' .btn-menu\'); var n=b.querySelector(\'.btn-menu__badge:not([data-sf-leaving])\'); SfUi.menuBadge(b, String((n ? +n.textContent : 0) + 1))']) ?>
</div>
