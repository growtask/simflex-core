<?php

/**
 * Демо HeaderModal: содержимое окна баннера на фоне окна (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Header\HeaderModal\HeaderModalTheme;
use Simflex\Core\Layout\Components\Promo\Header\HeaderModal\Layout as HeaderModal;

$modalTheme = HeaderModalTheme::from($theme);

?>
<div class="ui-showcase__row">
    <div style="width:440px;max-width:100%;box-sizing:border-box;padding:24px;border-radius:var(--radius-blocks);background:<?= $theme === 'dark' ? 'var(--color-main-gray-darker)' : 'var(--color-main-gray-white)' ?>;border:1px solid var(--color-main-gray-light)">
        <?= HeaderModal::drawHeaderModal(title: 'Скидки!', text: 'Не упустите!', buttonText: 'В каталог', buttonLink: '#', theme: $modalTheme) ?>
    </div>
</div>
