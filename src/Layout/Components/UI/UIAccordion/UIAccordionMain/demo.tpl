<?php

/**
 * Демо Accordion: размеры × стили, поля иконка, подзаголовок, комментарий и бейдж (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\UIAccordionMainSize;
use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\UIAccordionMainStyle;
use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\UIAccordionMainTheme;
use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\Layout as UIAccordionMain;

$accordionTheme = UIAccordionMainTheme::from($theme);
$description = '<p>Содержимое раскрытого блока: любой HTML.</p>';

?>
<?php foreach (UIAccordionMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <?php foreach (UIAccordionMainStyle::cases() as $style): ?>
        <ul class="ui-showcase__list">
            <?= UIAccordionMain::drawUIAccordionMain(
                title: $style->name,
                description: $description,
                style: $style,
                size: $size,
                theme: $accordionTheme,
            ) ?>
            <?= UIAccordionMain::drawUIAccordionMain(
                title: $style->name . ', все поля',
                subtitle: 'Подзаголовок',
                comment: 'Комментарий',
                badge: 'Бейдж',
                icon: 'check',
                description: $description,
                style: $style,
                size: $size,
                theme: $accordionTheme,
            ) ?>
        </ul>
    <?php endforeach; ?>
<?php endforeach; ?>
