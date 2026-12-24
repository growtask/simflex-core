<?php

/**
 * Демо PartsPlaceholdersAvatar: аватары всех размеров и стилей, заглушка изображения (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarSize;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarStyle;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\Layout as Placeholder;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarTheme;

$placeholderTheme = PartsPlaceholdersAvatarTheme::from($theme);

?>
<?php foreach (PartsPlaceholdersAvatarStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m">Аватар: <?= $style->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (PartsPlaceholdersAvatarSize::cases() as $size): ?>
            <?= Placeholder::drawPartsPlaceholdersAvatar('Иван Петров', size: $size, style: $style, theme: $placeholderTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Нет изображения</h3>
<div class="ui-showcase__row">
    <span class="ui-showcase__image"><?= Placeholder::drawPartsPlaceholdersAvatarNoImage(theme: $placeholderTheme) ?></span>
</div>
