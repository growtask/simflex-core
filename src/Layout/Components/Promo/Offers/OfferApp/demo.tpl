<?php

/**
 * Демо OfferApp: полоса bar и карточка card с QR-заглушкой; закрытие не запоминается (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Offers\OfferApp\Layout as OfferApp;
use Simflex\Core\Layout\Components\Promo\Offers\OfferApp\OfferAppStyle;
use Simflex\Core\Layout\Components\Promo\Offers\OfferApp\OfferAppTheme;

$appTheme = OfferAppTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= OfferApp::drawOfferApp(title: 'Приложение Simflex', sub: 'Бесплатно · рейтинг 4,8', style: OfferAppStyle::Bar, installLink: '#', remember: false, theme: $appTheme) ?>
</div>
<div class="ui-showcase__row">
    <?= OfferApp::drawOfferApp(title: 'Приложение Simflex', sub: 'Заказы, бонусы и акции в кармане', style: OfferAppStyle::Card, installLink: '#', remember: false, theme: $appTheme) ?>
</div>
