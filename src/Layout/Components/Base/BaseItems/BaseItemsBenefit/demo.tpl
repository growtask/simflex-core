<?php

/**
 * Демо BaseItemsBenefit: размеры, иконка и число, вертикально и горизонтально, по левому краю и по центру, карточка,
 * ссылка, линия и бейдж (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitAlign;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitLayout;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitSize;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitTheme;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitType;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\Layout as Benefit;

$benefitTheme = BaseItemsBenefitTheme::from($theme);
$items = [
    ['title' => 'Бесплатная доставка', 'text' => 'При заказе от 3000 ₽ привезём в удобное время', 'icon' => 'truck', 'number' => '01'],
    ['title' => 'Поддержка 24/7', 'text' => 'Ответим в чате и по телефону в любое время', 'icon' => 'messages-circle', 'number' => '02',
        'link' => ['text' => 'Написать', 'href' => '#chat']],
    ['title' => '10 лет на рынке', 'text' => 'Работаем с 2016 года, больше 40 000 клиентов', 'icon' => 'star', 'number' => '03',
        'badge' => 'Новое'],
];

?>
<?php foreach (BaseItemsBenefitLayout::cases() as $layout): ?>
    <?php foreach (BaseItemsBenefitAlign::cases() as $align): ?>
        <?php if ($layout === BaseItemsBenefitLayout::Horizontal && $align === BaseItemsBenefitAlign::Center) { continue; } ?>
        <?php foreach (BaseItemsBenefitType::cases() as $type): ?>
            <h3 class="ui-showcase__subtitle ui-m"><?= $layout->name ?>, <?= $align->name ?>, <?= $type->name ?></h3>
            <?php foreach (BaseItemsBenefitSize::cases() as $size): ?>
                <?= Benefit::drawBaseItemsBenefitList(
                    items: $items,
                    className: 'ui-showcase__row',
                    size: $size,
                    type: $type,
                    layout: $layout,
                    align: $align,
                    theme: $benefitTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    <?php endforeach; ?>
<?php endforeach; ?>
<h3 class="ui-showcase__subtitle ui-m">Карточка (card) и без линии (line)</h3>
<?= Benefit::drawBaseItemsBenefitList(items: $items, className: 'ui-showcase__row', card: true, theme: $benefitTheme) ?>
<ul class="ui-showcase__row">
    <?= Benefit::drawBaseItemsBenefit(title: 'Без линии', text: 'Знак без линии рядом', icon: 'check', line: false, theme: $benefitTheme) ?>
    <?= Benefit::drawBaseItemsBenefit(title: 'Без знака', text: 'Только заголовок и текст', line: false, theme: $benefitTheme) ?>
</ul>
