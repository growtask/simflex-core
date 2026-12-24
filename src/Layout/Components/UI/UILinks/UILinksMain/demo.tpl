<?php

/**
 * Демо Link: размеры × стили, с иконками, внешняя ссылка (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\Layout as Link;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\UILinksMainSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\UILinksMainStyle;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\UILinksMainTheme;

$linkTheme = UILinksMainTheme::from($theme);

?>
<?php foreach (UILinksMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILinksMainStyle::cases() as $style): ?>
            <?= Link::drawUILinksMain(text: $style->name, href: '#link', style: $style, size: $size, theme: $linkTheme) ?>
            <?= Link::drawUILinksMain(
                text: 'С иконками',
                href: '#link',
                iconLeft: 'home',
                iconRight: 'arrow-right',
                style: $style,
                size: $size,
                theme: $linkTheme,
            ) ?>
            <?= Link::drawUILinksMain(
                text: 'Внешняя',
                href: 'https://example.com',
                external: true,
                style: $style,
                size: $size,
                theme: $linkTheme,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
