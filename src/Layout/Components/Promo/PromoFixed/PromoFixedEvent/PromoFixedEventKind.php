<?php

namespace Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent;

/**
 * Вид события (Figma: Promo/Fixed/event, свойство kind): задаёт маркер, его цвет и название по умолчанию
 */
enum PromoFixedEventKind: string
{
    case News = 'news';
    case Sale = 'sale';
    case Order = 'order';
    case Price = 'price';
    case Bonus = 'bonus';

    /** Иконка маркера (спрайт сайта) */
    public function getIcon(): string
    {
        return match ($this) {
            self::News => 'megaphone',
            self::Sale => 'percent',
            self::Order => 'truck',
            self::Price => 'trending-down',
            self::Bonus => 'gift',
        };
    }

    /** Название вида по умолчанию (над временем) */
    public function getLabel(): string
    {
        return match ($this) {
            self::News => 'Новости',
            self::Sale => 'Скидки',
            self::Order => 'Заказ',
            self::Price => 'Цена снизилась',
            self::Bonus => 'Бонусы',
        };
    }
}
