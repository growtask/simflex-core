<?php

/**
 * Демо BaseGeoList: список городов и «Ничего не найдено», вид desktop и mobile (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoList\BaseGeoListStyle;
use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoList\BaseGeoListTheme;
use Simflex\Core\Layout\Components\Base\BaseGeo\BaseGeoList\Layout as BaseGeoList;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;

$cities = ['Москва', 'Московский', 'Мурманск', 'Мытищи', 'Набережные Челны', 'Нижний Новгород'];
// пункты списка — вкладки Tabs/main: стили вкладки подключаются отрисовкой
Tab::drawUITabsMain(text: '');

?>
<?php foreach (BaseGeoListStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <div class="ui-showcase__row" style="align-items:flex-start">
        <div style="width:360px"><?= BaseGeoList::drawBaseGeoList($cities, 'ui-geo-list-' . $style->value . '-' . $theme, $style, BaseGeoListTheme::from($theme)) ?></div>
        <div style="width:360px"><?= BaseGeoList::drawBaseGeoList($cities, 'ui-geo-empty-' . $style->value . '-' . $theme, $style, BaseGeoListTheme::from($theme), empty: true) ?></div>
    </div>
<?php endforeach; ?>
