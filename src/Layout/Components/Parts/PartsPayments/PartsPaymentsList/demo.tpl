<?php

/**
 * Демо PartsPaymentsList: ряд всех знаков и выбранных, одноцветный вариант (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoSystem;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsLogo\PartsPaymentsLogoStyle;
use Simflex\Core\Layout\Components\Parts\PartsPayments\PartsPaymentsList\Layout as PartsPaymentsList;

$style = $theme === 'dark' ? PartsPaymentsLogoStyle::MonochromeDark : PartsPaymentsLogoStyle::Monochrome;

?>
<h3 class="ui-showcase__subtitle ui-m">Все</h3>
<div class="ui-showcase__row">
    <?= PartsPaymentsList::drawPartsPaymentsList() ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Выбранные, одноцветные</h3>
<div class="ui-showcase__row">
    <?= PartsPaymentsList::drawPartsPaymentsList([PartsPaymentsLogoSystem::GooglePay, PartsPaymentsLogoSystem::Mastercard, PartsPaymentsLogoSystem::Maestro], $style) ?>
</div>
