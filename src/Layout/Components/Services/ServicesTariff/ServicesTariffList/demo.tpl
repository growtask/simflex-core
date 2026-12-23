<?php

/**
 * Демо ServicesTariffList: три тарифа, период месяц и год (переключатель меняет цены), вид телефона — слайдер с точками
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffList\Layout as ServicesTariffList;
use Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffList\ServicesTariffListPeriod;
use Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffList\ServicesTariffListTheme;

$features = static fn(int $n): array => array_map(static fn(int $i): array => [
    'text' => 'Функция ' . $i,
    'included' => $i <= $n,
], range(1, 5));
$tariffs = [
    ['name' => 'Базовый', 'description' => 'Для старта', 'price' => '5 000 ₽', 'period' => '/ мес',
        'year' => ['price' => '48 000 ₽', 'period' => '/ год', 'oldPrice' => '60 000 ₽', 'discount' => '-20%'], 'features' => $features(2)],
    ['name' => 'Стандарт', 'description' => 'Для небольших проектов', 'label' => 'Хит', 'price' => '10 000 ₽', 'period' => '/ мес',
        'year' => ['price' => '96 000 ₽', 'period' => '/ год', 'oldPrice' => '120 000 ₽', 'discount' => '-20%'], 'features' => $features(4), 'featured' => true],
    ['name' => 'Премиум', 'description' => 'Для крупных проектов', 'price' => '20 000 ₽', 'period' => '/ мес',
        'year' => ['price' => '192 000 ₽', 'period' => '/ год', 'oldPrice' => '240 000 ₽', 'discount' => '-20%'], 'features' => $features(5)],
];
$listTheme = ServicesTariffListTheme::from($theme);

?>
<?php foreach (ServicesTariffListPeriod::cases() as $period): ?>
    <h3 class="ui-showcase__subtitle ui-m">Период: <?= $period->name ?> — переключатель меняет цены у всех тарифов</h3>
    <?= ServicesTariffList::drawServicesTariffList($tariffs, $period, $listTheme, yearBadge: '-20%') ?>
<?php endforeach; ?>
<h3 class="ui-showcase__subtitle ui-m">Вид телефона: слайдер с точками</h3>
<div style="max-width:414px">
    <?= ServicesTariffList::drawServicesTariffList($tariffs, theme: $listTheme, yearBadge: '-20%', className: 'tariff-list_view_mobile') ?>
</div>
