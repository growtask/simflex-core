<?php

/**
 * Демо UIButtonsSocial: форма × размер × все стили (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocial\UIButtonsSocialSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocial\UIButtonsSocialStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocial\UIButtonsSocialTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocial\UIButtonsSocialType;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocial\Layout as UIButtonsSocial;

$socialTheme = UIButtonsSocialTheme::from($theme);

?>
<?php foreach (UIButtonsSocialType::cases() as $type): ?>
    <?php foreach (UIButtonsSocialSize::cases() as $size): ?>
        <h3 class="ui-showcase__subtitle ui-m"><?= $type->name ?>, <?= $size->name ?></h3>
        <div class="ui-showcase__row">
            <?php foreach (UIButtonsSocialStyle::cases() as $style): ?>
                <?= UIButtonsSocial::drawUIButtonsSocial(style: $style, type: $type, size: $size, theme: $socialTheme) ?>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
