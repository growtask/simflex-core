<?php

/**
 * Демо PromoFixedPanel: closed, open (лента с событиями и действиями), empty, loading, error. Панели выведены в потоке
 * страницы (inline) вместо закрепления в углу; открытие, фильтры и «Прочитать все» работают (витрина Layout\LayoutShowcase).
 * Только десктоп: на tablet и mobile панель в макете не выводится
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\PromoFixedEventKind;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\PromoFixedEventTheme;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\Layout as PromoFixedEvent;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedPanel\PromoFixedPanelState;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedPanel\PromoFixedPanelTheme;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedPanel\Layout as PromoFixedPanel;

$eventTheme = PromoFixedEventTheme::from($theme);
$panelTheme = PromoFixedPanelTheme::from($theme);
$actions = [['text' => 'Смотреть', 'link' => '#'], ['text' => 'Позже']];
$content = PromoFixedEvent::drawPromoFixedEvent(title: 'Новая коллекция в каталоге', text: 'Весенние новинки уже в продаже: смотрите новое и первые скидки.', time: 'Сегодня', image: '/placeholder.jpg', actions: $actions, theme: $eventTheme)
    . PromoFixedEvent::drawPromoFixedEvent(title: 'До −30% до воскресенья', text: 'Скидка на всю категорию, цена уже обновлена.', time: '2 ч назад', kind: PromoFixedEventKind::Sale, actions: $actions, theme: $eventTheme)
    . PromoFixedEvent::drawPromoFixedEvent(title: 'Заказ готов к выдаче', text: 'Заберите в пункте выдачи за 5 дней.', time: 'Вчера', kind: PromoFixedEventKind::Order, theme: $eventTheme);
$filters = [['key' => 'all', 'text' => 'Все'], ['key' => 'news', 'text' => 'Новости'], ['key' => 'order', 'text' => 'Заказы'], ['key' => 'sale', 'text' => 'Скидки']];
$ctas = [['text' => 'Получить прайс', 'link' => '#'], ['text' => 'Связаться', 'link' => '#', 'icon' => 'messages-circle']];

?>
<?php foreach (PromoFixedPanelState::cases() as $state): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $state->name ?></h3>
    <div class="ui-showcase__row">
        <?= PromoFixedPanel::drawPromoFixedPanel(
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
