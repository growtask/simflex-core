<?php

/**
 * Демо FixedCta: строка-ссылка и строка-кнопка; hover и press - CSS (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Fixed\FixedCta\FixedCtaTheme;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedCta\Layout as FixedCta;

$ctaTheme = FixedCtaTheme::from($theme);

?>
<div class="ui-showcase__row">
    <?= FixedCta::drawFixedCta(text: 'Получить прайс', link: '#', theme: $ctaTheme) ?>
    <?= FixedCta::drawFixedCta(text: 'Связаться', icon: 'messages-circle', theme: $ctaTheme) ?>
</div>
