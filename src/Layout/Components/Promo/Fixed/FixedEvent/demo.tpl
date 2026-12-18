<?php

/**
 * Демо FixedEvent: пять видов события, карточка без картинки и действий (витрина Layout\LayoutShowcase).
 * Закрытие не запоминается (нет id); hover и press - CSS, рамка цвета бренда при наведении
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\FixedEventKind;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\FixedEventTheme;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\Layout as FixedEvent;

$eventTheme = FixedEventTheme::from($theme);
$actions = [['text' => 'Смотреть', 'link' => '#'], ['text' => 'Позже']];
$items = [
    [FixedEventKind::News, 'Новая коллекция в каталоге', 'Весенние новинки уже в продаже: смотрите новое и первые скидки.', 'Сегодня'],
    [FixedEventKind::Sale, 'До −30% до воскресенья', 'Скидка на всю категорию, цена уже обновлена.', '2 ч назад'],
    [FixedEventKind::Order, 'Заказ готов к выдаче', 'Заберите в пункте выдачи за 5 дней, код в заказе.', 'Вчера'],
    [FixedEventKind::Price, 'Цена сохранённого товара упала', 'Теперь он дешевле на 120 ₽, чем неделю назад.', '3 ч назад'],
    [FixedEventKind::Bonus, '300 баллов сгорят через 7 дней', 'Потратьте баллы на следующий заказ.', 'Сегодня'],
];

?>
<h3 class="ui-showcase__subtitle ui-m">Виды события</h3>
<div class="ui-showcase__row">
    <?php foreach ($items as [$kind, $title, $text, $time]): ?>
        <?= FixedEvent::drawFixedEvent(title: $title, text: $text, time: $time, kind: $kind, image: '/placeholder.jpg', actions: $actions, theme: $eventTheme) ?>
    <?php endforeach; ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Без картинки, описания, действий и точки</h3>
<div class="ui-showcase__row">
    <?= FixedEvent::drawFixedEvent(title: 'Заказ передан в доставку', time: 'Сегодня', kind: FixedEventKind::Order, unread: false, theme: $eventTheme) ?>
</div>
