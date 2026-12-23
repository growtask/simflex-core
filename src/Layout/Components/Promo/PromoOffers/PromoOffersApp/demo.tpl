<?php

/**
 * Демо PromoOffersApp: полоса bar и карточка card с QR-заглушкой; закрытие не запоминается (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersApp\Layout as PromoOffersApp;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersApp\PromoOffersAppStyle;
use Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersApp\PromoOffersAppTheme;

$appTheme = PromoOffersAppTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= PromoOffersApp::drawPromoOffersApp(title: 'Приложение Simflex', sub: 'Бесплатно · рейтинг 4,8', style: PromoOffersAppStyle::Bar, installLink: '#', remember: false, theme: $appTheme) ?>
</div>
<div class="ui-showcase__row">
    <?= PromoOffersApp::drawPromoOffersApp(title: 'Приложение Simflex', sub: 'Заказы, бонусы и акции в кармане', style: PromoOffersAppStyle::Card, installLink: '#', remember: false, theme: $appTheme) ?>
</div>
