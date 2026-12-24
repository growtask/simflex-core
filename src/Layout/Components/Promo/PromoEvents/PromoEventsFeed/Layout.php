<?php

namespace Simflex\Core\Layout\Components\Promo\PromoEvents\PromoEventsFeed;

use Simflex\Core\Layout\Components\Parts\PartsStates\Layout as PartsStates;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesStyle;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Секция событий (Figma: Promo/Events/feed): область списка событий и её состояние ошибки - `Parts\PartsStates` error с
 * кнопкой «Повторить». Сам список (заголовок, фильтры, сетка карточек `PromoFixedEvent`, «Загрузить ещё») собирается на странице и
 * передаётся в `content`. Ширина блока ошибки (700, 628, 480 px и на весь экран на телефоне) зависит от ширины экрана: свойство
 * style из Figma отдельного параметра не имеет.
 *
 * Контейнер - `role="region"` с `aria-live="polite"` и `aria-busy`: переключение списка и ошибки читает скринридер. Нажатие
 * «Повторить» ставит `aria-busy`, блокирует кнопку и шлёт на секцию `event-feed:retry`; загрузку и итог ведёт код сайта:
 * `window.SfEventFeed.setState(root, 'default' | 'error')`.
 *
 * Классы-связи с Figma: .event-feed (feed), __content (список), __error (error).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $content HTML списка событий (показывается в состоянии default)
     * @param string $label Название области для скринридера
     * @param string $errorTitle Заголовок ошибки
     * @param string $errorText Текст ошибки
     * @param string $retryText Подпись кнопки; пусто - подпись состояния
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoEventsFeed(
        string               $content = '',
        string               $label = 'События',
        string               $errorTitle = 'Не удалось загрузить',
        string               $errorText = 'Проверьте соединение и повторите',
        string               $retryText = '',
        PromoEventsFeedState $state = PromoEventsFeedState::Default,
        PromoEventsFeedTheme $theme = PromoEventsFeedTheme::Light,
        string               $className = '',
        array                $attributes = []
    ): string {
        // Блок ошибки готовим здесь: его стили и разметка нужны и скрипту, когда ошибка приходит позже
        $error = PartsStates::drawPartsStates(
            style: PartsStatesStyle::Error,
            theme: PartsStatesTheme::from($theme->value),
            title: $errorTitle,
            text: $errorText,
            secondaryButton: false,
            primaryText: $retryText,
            primaryAttributes: ['type' => 'button', 'data-event-feed-retry' => ''],
            className: 'event-feed__error',
            attributes: ['role' => 'group'],
        );

        return static::draw(compact('content', 'label', 'error', 'className', 'attributes') + [
            'state' => $state->value,
            'theme' => $theme->value,
        ]);
    }
}
