<?php

/**
 * Демо PartsDeliveryLogo: все знаки в трёх вариантах, знак со ссылкой (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoService;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\Layout as PartsDeliveryLogo;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoStyle;

?>
<?php foreach (PartsDeliveryLogoStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?php /* знаки для тёмного фона кладём на тёмную подложку, на светлой они не видны */ ?>
    <div class="ui-showcase__row"<?= $style === PartsDeliveryLogoStyle::MonochromeDark ? ' style="background: var(--color-main-gray-black); padding: 20px;"' : '' ?>>
        <?php foreach (PartsDeliveryLogoService::cases() as $service): ?>
            <?= PartsDeliveryLogo::drawPartsDeliveryLogo($service, $style) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Ссылка</h3>
<div class="ui-showcase__row">
    <?= PartsDeliveryLogo::drawPartsDeliveryLogo(PartsDeliveryLogoService::FivePost, href: '#5post') ?>
</div>
