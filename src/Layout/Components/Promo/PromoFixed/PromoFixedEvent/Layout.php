<?php

namespace Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedEvent;

use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка оповещения о событии сайта (Figma: Promo/Fixed/event): картинка, вид и время, точка «не прочитано»,
 * крестик, заголовок, описание и до двух действий (основное и «Позже»). Состояния static, hover и press - CSS
 * (:hover, :active, у hover и press рамка цвета бренда). Закрытие и прочтение делает script.js: крестик скрывает карточку
 * и шлёт на неё событие `fixed-event:close`, переход по ссылке действия или карточки снимает точку и шлёт
 * `fixed-event:read`; запоминает выбор панель PromoFixedPanel (по `id`). Без заголовка карточка не выводится.
 *
 * Переключатели Figma: image - `$image`, description - `$text`, actions - `$actions`, close - `$close`, unread - `$unread`.
 * Классы-связи с Figma: .fixed-event (event), __img (img-block), __head (head), __marker (marker), __meta (meta),
 * __unread (unread), __close (close), __title (title), __text (description), __actions (actions).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок события
     * @param string $text Описание; пусто - без описания
     * @param string $time Время или дата («Сегодня», «2 ч назад»)
     * @param string $label Название вида; пусто - название вида по умолчанию
     * @param string $id Устойчивый ключ события: по нему запоминаются закрытие и прочтение; пусто - не запоминается
     * @param string $image Адрес картинки; пусто - без картинки
     * @param string $imageAlt Описание картинки (по умолчанию декоративная)
     * @param array<int,array{text?:string,link?:string,attributes?:array<string,string>}> $actions До двух действий:
     *        первое основное, второе светлое
     * @param bool $unread Показывать точку «не прочитано»
     * @param bool $close Показывать крестик
     * @param string $closeLabel Доступное имя крестика
     * @param string $link Адрес всей карточки (заголовок становится ссылкой); пусто - карточка не ссылка
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoFixedEvent(
        string               $title = '',
        string               $text = '',
        string               $time = '',
        PromoFixedEventKind  $kind = PromoFixedEventKind::News,
        string               $label = '',
        string               $id = '',
        string               $image = '',
        string               $imageAlt = '',
        array                $actions = [],
        bool                 $unread = true,
        bool                 $close = true,
        string               $closeLabel = 'Закрыть',
        string               $link = '',
        PromoFixedEventTheme $theme = PromoFixedEventTheme::Light,
        string               $className = '',
        array                $attributes = []
    ): string {
        if (trim($title) === '') {
            return '';
        }

        $actions = array_slice(array_values(array_filter(
            $actions,
            static fn($action) => is_array($action) && trim((string)($action['text'] ?? '')) !== ''
        )), 0, 2);

        return static::draw(compact(
            'title',
            'text',
            'time',
            'id',
            'image',
            'imageAlt',
            'actions',
            'unread',
            'close',
            'closeLabel',
            'link',
            'className',
            'attributes'
        ) + [
            'kind' => $kind->value,
            'icon' => $kind->getIcon(),
            'label' => $label !== '' ? $label : $kind->getLabel(),
            'theme' => $theme->value,
        ]);
    }
}
