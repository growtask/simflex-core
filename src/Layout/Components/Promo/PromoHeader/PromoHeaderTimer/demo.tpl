<?php

/**
 * Демо PromoHeaderTimer: отсчёт до конца предложения с кнопкой и без (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTimer\PromoHeaderTimerTheme;
use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTimer\Layout as PromoHeaderTimer;

$timerTheme = PromoHeaderTimerTheme::from($theme);
// Время фиксировано: на витрине показано 2 д 14 ч 35 м 08 с
$now = 1_800_000_000;
$endsAt = $now + 2 * 86400 + 14 * 3600 + 35 * 60 + 8;

?>
<h3 class="ui-showcase__subtitle ui-m">С кнопкой</h3>
<div class="ui-showcase__row">
    <?= PromoHeaderTimer::drawPromoHeaderTimer(endsAt: $endsAt, now: $now, text: 'Скидки закончатся через', buttonText: 'В каталог', buttonLink: '#', theme: $timerTheme, remember: false, className: 'ui-showcase__fill') ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Без кнопки</h3>
<div class="ui-showcase__row">
    <?= PromoHeaderTimer::drawPromoHeaderTimer(endsAt: $endsAt, now: $now, text: 'Скидки закончатся через', theme: $timerTheme, remember: false, className: 'ui-showcase__fill') ?>
</div>
