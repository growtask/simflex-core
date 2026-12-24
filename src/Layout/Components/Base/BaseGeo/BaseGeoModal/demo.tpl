<?php

/**
 * Демо BaseGeoModal: кнопка города с живым окном (вопрос при загрузке выключен), открытое окно desktop и mobile
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoModal\BaseGeoModalStyle;
use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoModal\BaseGeoModalTheme;
use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoModal\Layout as BaseGeoModal;

$cities = ['Москва', 'Московский', 'Мурманск', 'Мытищи', 'Набережные Челны', 'Нижний Новгород', 'Новосибирск', 'Омск'];
$geoTheme = BaseGeoModalTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">Живое окно: нажмите на город</h3>
<div class="ui-showcase__row" style="min-height:320px;align-items:flex-start">
    <?= BaseGeoModal::drawBaseGeoModal(guess: 'Москва', cities: $cities, storageKey: 'ui-geo-' . $theme, theme: $geoTheme) ?>
</div>
<?php foreach (BaseGeoModalStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m">Открытое окно: <?= $style->name ?></h3>
    <div class="ui-showcase__row" style="align-items:flex-start">
        <div style="width:<?= $style === BaseGeoModalStyle::Mobile ? 382 : 420 ?>px">
            <?= BaseGeoModal::drawBaseGeoModal(guess: 'Москва', cities: $cities, theme: $geoTheme, open: true, style: $style) ?>
        </div>
    </div>
<?php endforeach; ?>
