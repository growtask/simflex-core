<?php

/**
 * Демо Badge: все размеры и стили, точка, иконка (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainSize;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainStyle;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\Layout as UIBadgesMain;

?>
<?php foreach (UIBadgesMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIBadgesMainStyle::cases() as $style): ?>
            <?= UIBadgesMain::drawUIBadgesMain(text: $style->name, style: $style, size: $size) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">С иконкой и точкой</h3>
<div class="ui-showcase__row">
    <?php foreach (UIBadgesMainSize::cases() as $size): ?>
        <?= UIBadgesMain::drawUIBadgesMain(text: 'icon', icon: 'check', size: $size) ?>
        <?= UIBadgesMain::drawUIBadgesMain(text: 'dot', dot: true, size: $size) ?>
    <?php endforeach; ?>
</div>
