<?php

namespace Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedPanel;

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\Layout as PromoFixedCta;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\PromoFixedCtaTheme;
use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent\Layout as PromoFixedEvent;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Закреплённая панель (Figma: Promo/Fixed/fixed): кнопка со счётчиком в правом нижнем углу экрана и открытая панель с
 * заголовком, «Прочитать все», фильтрами, лентой событий под маской затухания и строками действий. Только десктоп
 * (на tablet и mobile панель не выводится, как в макете). Содержимое свободное: передайте карточки PromoFixedEvent в
 * `$content` или любой другой блок. script.js: открытие и закрытие (кнопка, крестик, Esc, возврат фокуса на кнопку),
 * фильтры по виду события (`data-fixed-event` карточки), «Прочитать все», счётчик по непрочитанным карточкам, показ
 * «Событий пока нет», когда все карточки закрыты или отфильтрованы. Закрытие и прочтение карточек запоминаются в
 * браузере (`localStorage`, ключ `simflex:fixed-events`, с `try/catch`) по `data-event-id`. Состояние error: кнопка
 * «Повторить» шлёт на панель событие `fixed-panel:retry`, перезагрузку делает код сайта.
 *
 * Переключатели Figma: filters - `$filters`, cta - `$ctas`. Классы-связи с Figma: .fixed-panel (fixed), __trigger
 * (trigger), __counter (counter), __panel (открытая панель), __title (title), __read (read), __close (close),
 * __filters (filters), __chip (chip), __line (line), __scroll и __content (content), __mask (mask), __ctas (cta).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $content HTML ленты (карточки PromoFixedEvent)
     * @param array<int,array{key?:string,text?:string}> $filters Фильтры: `key` - вид события (news, sale, order, price,
     *        bonus), первый фильтр «все» с ключом `all`; без фильтров полоса не выводится
     * @param array<int,array{text?:string,link?:string,icon?:string,attributes?:array<string,string>}> $ctas Строки действий
     * @param int $counter Число непрочитанных; JS пересчитывает его по карточкам
     * @param string $title Заголовок панели
     * @param string $readAllText Подпись «Прочитать все»
     * @param string $openLabel Доступное имя кнопки открытия
     * @param string $closeLabel Доступное имя крестика
     * @param string $emptyTitle Заголовок пустого состояния
     * @param string $emptyText Текст пустого состояния
     * @param string $errorTitle Заголовок ошибки
     * @param string $errorText Текст ошибки
     * @param string $retryText Подпись кнопки «Повторить»
     * @param bool $inline Выводить в потоке страницы, не закреплять (витрина)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoFixedPanel(
        PromoFixedPanelState $state = PromoFixedPanelState::Closed,
        string               $content = '',
        array                $filters = [],
        array                $ctas = [],
        int                  $counter = 0,
        string               $title = 'Что нового?',
        string               $readAllText = 'Прочитать все',
        string               $openLabel = 'Что нового: открыть панель',
        string               $closeLabel = 'Закрыть',
        string               $emptyTitle = 'Событий пока нет',
        string               $emptyText = 'Здесь появятся акции и новости',
        string               $errorTitle = 'Не удалось загрузить',
        string               $errorText = 'Проверьте соединение и повторите',
        string               $retryText = 'Повторить',
        PromoFixedPanelTheme $theme = PromoFixedPanelTheme::Light,
        bool                 $inline = false,
        string               $className = '',
        array                $attributes = []
    ): string {
        // Карточки и строки действий рисуются в шаблоне панели: подключаем их стили и скрипты
        LayoutManager::useLayout(PromoFixedEvent::class);
        LayoutManager::useLayout(PromoFixedCta::class);

        $filters = array_values(array_filter(
            $filters,
            static fn($filter) => is_array($filter) && trim((string)($filter['text'] ?? '')) !== ''
        ));
        $ctas = array_values(array_filter(
            $ctas,
            static fn($cta) => is_array($cta) && trim((string)($cta['text'] ?? '')) !== ''
        ));

        return static::draw(compact(
            'content',
            'filters',
            'ctas',
            'title',
            'readAllText',
            'openLabel',
            'closeLabel',
            'emptyTitle',
            'emptyText',
            'errorTitle',
            'errorText',
            'retryText',
            'inline',
            'className',
            'attributes'
        ) + [
            'state' => $state->value,
            'counter' => max(0, $counter),
            'theme' => $theme->value,
            'ctaTheme' => $theme === PromoFixedPanelTheme::Dark ? PromoFixedCtaTheme::Dark : PromoFixedCtaTheme::Light,
        ]);
    }
}
