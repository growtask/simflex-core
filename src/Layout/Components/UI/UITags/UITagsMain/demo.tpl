<?php

/**
 * Демо Tag: размеры × стили, с иконкой и закрытием (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\Layout as UITagsMain;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainSize;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainStyle;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainTheme;

$tagTheme = UITagsMainTheme::from($theme);

?>
<?php foreach (UITagsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UITagsMainStyle::cases() as $style): ?>
            <?= UITagsMain::drawUITagsMain(text: $style->name, style: $style, size: $size, theme: $tagTheme) ?>
            <?= UITagsMain::drawUITagsMain(
                text: 'с иконкой',
                style: $style,
                size: $size,
                theme: $tagTheme,
                icon: 'filter',
                close: true,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
