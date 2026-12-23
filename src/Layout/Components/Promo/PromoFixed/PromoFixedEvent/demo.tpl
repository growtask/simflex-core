<?php

/**
 * Демо PromoFixedEvent: пять видов события, карточка без картинки и действий (витрина Layout\LayoutShowcase).
 * Закрытие не запоминается (нет id); hover и press - CSS, рамка цвета бренда при наведении
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\PromoFixedEventKind;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\PromoFixedEventTheme;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\Layout as PromoFixedEvent;

$eventTheme = PromoFixedEventTheme::from($theme);
$actions = [['text' => 'Смотреть', 'link' => '#'], ['text' => 'Позже']];
$items = [
    [PromoFixedEventKind::News, 'Новая коллекция в каталоге', 'Весенние новинки уже в продаже: смотрите новое и первые скидки.', 'Сегодня'],
    [PromoFixedEventKind::Sale, 'До −30% до воскресенья', 'Скидка на всю категорию, цена уже обновлена.', '2 ч назад'],
    [PromoFixedEventKind::Order, 'Заказ готов к выдаче', 'Заберите в пункте выдачи за 5 дней, код в заказе.', 'Вчера'],
    [PromoFixedEventKind::Price, 'Цена сохранённого товара упала', 'Теперь он дешевле на 120 ₽, чем неделю назад.', '3 ч назад'],
    [PromoFixedEventKind::Bonus, '300 баллов сгорят через 7 дней', 'Потратьте баллы на следующий заказ.', 'Сегодня'],
];

?>
<h3 class="ui-showcase__subtitle ui-m">Виды события</h3>
<div class="ui-showcase__row">
    <?php foreach ($items as [$kind, $title, $text, $time]): ?>
        <?= PromoFixedEvent::drawPromoFixedEvent(title: $title, text: $text, time: $time, kind: $kind, image: '/placeholder.jpg', actions: $actions, theme: $eventTheme) ?>
    <?php endforeach; ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Без картинки, описания, действий и точки</h3>
<div class="ui-showcase__row">
    <?= PromoFixedEvent::drawPromoFixedEvent(title: 'Заказ передан в доставку', time: 'Сегодня', kind: PromoFixedEventKind::Order, unread: false, theme: $eventTheme) ?>
</div>
