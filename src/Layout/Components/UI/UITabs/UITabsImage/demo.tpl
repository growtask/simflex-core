<?php

/**
 * Демо UITabsImage: размеры × стили, активный, отключённый, с картинкой и иконкой (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsImage\Layout as UITabsImage;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsImage\UITabsImageSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsImage\UITabsImageStyle;

$tabTheme = UITabsMainTheme::from($theme);
// встроенная картинка (градиент), чтобы демо не зависело от файлов
$picture = 'data:image/svg+xml,' . rawurlencode(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1">'
    . '<stop offset="0" stop-color="#7fa8e6"/><stop offset="1" stop-color="#d2e2f7"/></linearGradient></defs>'
    . '<rect width="64" height="64" fill="url(#g)"/></svg>'
);

?>
<?php foreach (UITabsImageSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <?php foreach (UITabsImageStyle::cases() as $style): ?>
        <div class="ui-showcase__row">
            <?= UITabsImage::drawUITabsImage(
                text: $style->name,
                description: 'Description',
                image: $picture,
                badge: '3',
                iconRight: 'chevron-m-down',
                style: $style,
                size: $size,
                theme: $tabTheme,
            ) ?>
            <?= UITabsImage::drawUITabsImage(
                text: 'active',
                description: 'Description',
                image: $picture,
                iconRight: 'chevron-m-down',
                style: $style,
                size: $size,
                theme: $tabTheme,
                active: true,
            ) ?>
            <?= UITabsImage::drawUITabsImage(
                text: 'disabled',
                description: 'Description',
                image: $picture,
                style: $style,
                size: $size,
                theme: $tabTheme,
                disabled: true,
            ) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Иконка вместо картинки, без описания</h3>
<div class="ui-showcase__row">
    <?= UITabsImage::drawUITabsImage(text: 'Иконка', description: 'Description', icon: 'home', theme: $tabTheme) ?>
    <?= UITabsImage::drawUITabsImage(text: 'Без описания', image: $picture, link: '#tab-image', theme: $tabTheme) ?>
</div>
