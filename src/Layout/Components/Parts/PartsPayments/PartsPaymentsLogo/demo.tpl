<?php

/**
 * Демо PartsPaymentsLogo: все знаки в трёх вариантах, знак со ссылкой (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoSystem;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\Layout as PartsPaymentsLogo;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoStyle;

?>
<?php foreach (PartsPaymentsLogoStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?php /* знаки для тёмного фона кладём на тёмную подложку, на светлой они не видны */ ?>
    <div class="ui-showcase__row"<?= $style === PartsPaymentsLogoStyle::MonochromeDark ? ' style="background: var(--color-main-gray-black); padding: 20px;"' : '' ?>>
        <?php foreach (PartsPaymentsLogoSystem::cases() as $system): ?>
            <?= PartsPaymentsLogo::drawPartsPaymentsLogo($system, $style) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Ссылка</h3>
<div class="ui-showcase__row">
    <?= PartsPaymentsLogo::drawPartsPaymentsLogo(PartsPaymentsLogoSystem::GooglePay, href: '#google-pay') ?>
</div>
