<?php

/**
 * Демо EmailMarketingMain: все рассылки (витрина Layout\LayoutShowcase).
 * Письма только светлые, поэтому в обеих темах витрины они одинаковы
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Email\EmailMarketing\EmailMarketingMain\EmailMarketingMainType;
use Simflex\Core\Layout\Components\Email\EmailMarketing\EmailMarketingMain\Layout as EmailMarketingMain;
use Simflex\Core\Mail\EmailDemo;

?>
<?php foreach (EmailMarketingMainType::cases() as $type): ?>
    <?= EmailDemo::show($type->value, EmailMarketingMain::drawEmailMarketingMain(
        ...match ($type) {
            EmailMarketingMainType::Subscribe => [
                'title' => 'Подарок: скидка 10%',
                'text' => 'Спасибо за подписку! Используйте промокод на первый заказ. Он действует 14 дней.',
                'code' => 'WELCOME10',
            ],
            EmailMarketingMainType::Promo => [
                'title' => 'Осенняя распродажа',
                'text' => 'Алексей, распродажа идёт до 31 окт.',
                'list' => ['Скидки до 40% во всех категориях', 'Бесплатная доставка от 5 000 ₽', 'Двойные бонусные баллы'],
            ],
            EmailMarketingMainType::Referral => [
                'title' => 'Пригласите друга — 500 баллов',
                'text' => 'Поделитесь личной ссылкой. Когда друг сделает первый заказ, вы оба получите по 500 бонусных баллов.',
            ],
            EmailMarketingMainType::WishlistDigest => [
                'text' => 'Изменились три товара из избранного: цены снизились, есть новинки.',
                'products' => EmailDemo::PRODUCTS,
            ],
            EmailMarketingMainType::NewArrivals => [
                'text' => 'Три новых товара бренда, на который вы подписаны.',
                'products' => EmailDemo::PRODUCTS,
            ],
        },
        type: $type,
        href: '#',
        layout: EmailDemo::LAYOUT,
    )) ?>
<?php endforeach ?>
