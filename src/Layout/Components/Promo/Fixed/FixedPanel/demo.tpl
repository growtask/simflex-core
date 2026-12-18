<?php

/**
 * Демо FixedPanel: closed, open (лента с событиями и действиями), empty, loading, error. Панели выведены в потоке
 * страницы (inline) вместо закрепления в углу; открытие, фильтры и «Прочитать все» работают (витрина Layout\LayoutShowcase).
 * Только десктоп: на tablet и mobile панель в макете не выводится
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\FixedEventKind;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\FixedEventTheme;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedEvent\Layout as FixedEvent;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedPanel\FixedPanelState;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedPanel\FixedPanelTheme;
use Simflex\Core\Layout\Components\Promo\Fixed\FixedPanel\Layout as FixedPanel;

$eventTheme = FixedEventTheme::from($theme);
$panelTheme = FixedPanelTheme::from($theme);
$actions = [['text' => 'Смотреть', 'link' => '#'], ['text' => 'Позже']];
$content = FixedEvent::drawFixedEvent(title: 'Новая коллекция в каталоге', text: 'Весенние новинки уже в продаже: смотрите новое и первые скидки.', time: 'Сегодня', image: '/placeholder.jpg', actions: $actions, theme: $eventTheme)
    . FixedEvent::drawFixedEvent(title: 'До −30% до воскресенья', text: 'Скидка на всю категорию, цена уже обновлена.', time: '2 ч назад', kind: FixedEventKind::Sale, actions: $actions, theme: $eventTheme)
    . FixedEvent::drawFixedEvent(title: 'Заказ готов к выдаче', text: 'Заберите в пункте выдачи за 5 дней.', time: 'Вчера', kind: FixedEventKind::Order, theme: $eventTheme);
$filters = [['key' => 'all', 'text' => 'Все'], ['key' => 'news', 'text' => 'Новости'], ['key' => 'order', 'text' => 'Заказы'], ['key' => 'sale', 'text' => 'Скидки']];
$ctas = [['text' => 'Получить прайс', 'link' => '#'], ['text' => 'Связаться', 'link' => '#', 'icon' => 'messages-circle']];

?>
<?php foreach (FixedPanelState::cases() as $state): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $state->name ?></h3>
    <div class="ui-showcase__row">
        <?= FixedPanel::drawFixedPanel(
            state: $state,
            content: $content,
            filters: $filters,
            ctas: $ctas,
            counter: 12,
            theme: $panelTheme,
            inline: true
        ) ?>
    </div>
<?php endforeach; ?>
