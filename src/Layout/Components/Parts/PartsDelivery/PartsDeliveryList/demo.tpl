<?php

/**
 * Демо PartsDeliveryList: ряд всех знаков и выбранных, одноцветный вариант (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoService;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryLogo\PartsDeliveryLogoStyle;
use Simflex\Core\Layout\Components\Parts\PartsDelivery\PartsDeliveryList\Layout as PartsDeliveryList;

$style = $theme === 'dark' ? PartsDeliveryLogoStyle::MonochromeDark : PartsDeliveryLogoStyle::Monochrome;

?>
<h3 class="ui-showcase__subtitle ui-m">Все</h3>
<div class="ui-showcase__row">
    <?= PartsDeliveryList::drawPartsDeliveryList() ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Выбранные, одноцветные</h3>
<div class="ui-showcase__row">
    <?= PartsDeliveryList::drawPartsDeliveryList([PartsDeliveryLogoService::FivePost, PartsDeliveryLogoService::Ozon, PartsDeliveryLogoService::Cdek], $style) ?>
</div>
