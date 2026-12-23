<?php

/**
 * Демо PromoFixedCta: строка-ссылка и строка-кнопка; hover и press - CSS (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\PromoFixedCtaTheme;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\Layout as PromoFixedCta;

$ctaTheme = PromoFixedCtaTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= PromoFixedCta::drawPromoFixedCta(text: 'Получить прайс', link: '#', theme: $ctaTheme) ?>
    <?= PromoFixedCta::drawPromoFixedCta(text: 'Связаться', icon: 'messages-circle', theme: $ctaTheme) ?>
</div>
