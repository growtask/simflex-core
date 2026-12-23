<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersApp;

/**
 * Вид баннера приложения (Figma: Promo/Offers/app, свойство style): bar - полоса 414 на телефоне, card - карточка 364 с QR-кодом на компьютере
 */
enum PromoOffersAppStyle: string
{
    case Bar = 'bar';
    case Card = 'card';
}
