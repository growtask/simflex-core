<?php

/**
 * Демо Contact: типы × стили × размеры (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactStyle;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactTheme;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\Layout as Contact;

$contactTheme = UILinksContactTheme::from($theme);
$values = [
    UILinksContactType::Phone->value => '+7 (999) 123-45-67',
    UILinksContactType::Email->value => 'info@example.com',
    UILinksContactType::Custom->value => '#custom',
];

?>
<?php foreach (UILinksContactSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UILinksContactStyle::cases() as $style): ?>
            <?php foreach (UILinksContactType::cases() as $type): ?>
                <?= Contact::drawUILinksContact(
                    text: $style->name . ', ' . $type->name,
                    value: $values[$type->value],
                    type: $type,
                    style: $style,
                    size: $size,
                    theme: $contactTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>
