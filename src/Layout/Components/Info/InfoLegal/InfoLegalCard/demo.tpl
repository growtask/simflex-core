<?php

/**
 * Демо InfoLegalCard: название, с описанием и датой, длинный текст (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoLegal\InfoLegalCard\InfoLegalCardTheme;
use Simflex\Core\Layout\Components\Info\InfoLegal\InfoLegalCard\Layout as InfoLegalCard;

$cardTheme = InfoLegalCardTheme::from($theme);

?>
<div style="display: flex; flex-direction: column; gap: 8px; max-width: 320px">
    <?= InfoLegalCard::drawInfoLegalCard(title: 'Публичная оферта', href: '#offer', theme: $cardTheme) ?>
    <?= InfoLegalCard::drawInfoLegalCard(
        title: 'Политика конфиденциальности',
        href: '#policy',
        description: 'Как мы храним и защищаем данные',
        theme: $cardTheme,
    ) ?>
    <?= InfoLegalCard::drawInfoLegalCard(
        title: 'Пользовательское соглашение и правила пользования сайтом',
        href: '#terms',
        description: 'Аккаунт, правила пользования сайтом и ответственность сторон',
        date: 'Обновлено 12 окт 2025 · PDF, 240 КБ',
        theme: $cardTheme,
    ) ?>
</div>
