<?php

namespace Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderTimer;

use Simflex\Core\Layout\Components\Promo\PromoHeader\PromoHeaderStatic\Layout as PromoHeaderStatic;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Баннер над шапкой с обратным отсчётом (Figma: Promo/Header/timer): текст, ячейки дни / часы / минуты / секунды,
 * кнопка и закрытие. На mobile отсчёт и кнопка уходят на вторую строку.
 *
 * Конец предложения задаётся меткой времени (секунды Unix, `$endsAt`); отсчёт сверяется со временем сервера
 * (`$now`, по умолчанию time() в момент вывода): script.js считает остаток по часам сервера, а не посетителя. Когда время вышло,
 * баннер скрывается и шлёт на document событие header-timer:end. Секунды скринридером не озвучиваются: подпись
 * «Осталось 2 д 14 ч 35 м» обновляется раз в минуту. Закрытие запоминается так же, как у PromoHeaderStatic (script.js
 * PromoHeaderStatic подключается автоматически). Если время уже вышло или `$endsAt` пуст, компонент ничего не выводит.
 *
 * Классы-связи с Figma: .header-timer (timer), __text (title), __units (timer), __unit (unit), __value, __caption,
 * __buttons, __button (main), __close (alt).
 */
class Layout extends LayoutBase
{
    /** Подписи ячеек по умолчанию: дни, часы, минуты, секунды */
    public const UNITS = ['d', 'h', 'm', 's'];

    /**
     * @param int $endsAt Конец предложения, секунды Unix; 0 - баннер не выводится
     * @param int|null $now Текущее время сервера, секунды Unix; null - time()
     * @param string $text Заголовок
     * @param string $buttonText Текст кнопки; без него или без ссылки кнопки нет
     * @param string $buttonLink Адрес кнопки
     * @param array<int,string> $units Подписи ячеек (4 значения): дни, часы, минуты, секунды
     * @param string $label Доступное имя региона
     * @param string $closeLabel Доступное имя кнопки закрытия
     * @param string $timeLabel Шаблон подписи остатка для скринридера: %1$d дней, %2$d часов, %3$d минут
     * @param bool $remember Запоминать закрытие в браузере; false - баннер закрывается до перезагрузки (витрина)
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты региона
     */
    public static function drawPromoHeaderTimer(
        int                   $endsAt = 0,
        ?int                  $now = null,
        string                $text = '',
        string                $buttonText = '',
        string                $buttonLink = '',
        array                 $units = self::UNITS,
        string                $label = 'Ограниченное предложение',
        string                $closeLabel = 'Закрыть',
        string                $timeLabel = 'Осталось: %1$d д %2$d ч %3$d мин',
        PromoHeaderTimerTheme $theme = PromoHeaderTimerTheme::Light,
        bool                  $remember = true,
        string                $className = '',
        array                 $attributes = []
    ): string {
        $now ??= time();
        $left = $endsAt - $now;
        if ($endsAt <= 0 || $left <= 0 || trim($text) === '') {
            return '';
        }
        // Скрипт закрытия и запоминания общий с PromoHeaderStatic
        LayoutManager::useLayout(PromoHeaderStatic::class);

        $units = array_values($units) + self::UNITS;

        return static::draw(
            compact('text', 'buttonText', 'buttonLink', 'label', 'closeLabel', 'className', 'attributes', 'endsAt', 'now', 'remember') + [
                'key' => PromoHeaderStatic::getKey($text . '|' . $endsAt, $buttonText, $buttonLink),
                'parts' => [
                    intdiv($left, 86400),
                    intdiv($left % 86400, 3600),
                    intdiv($left % 3600, 60),
                    $left % 60,
                ],
                'units' => array_slice($units, 0, 4),
                'timeLabel' => $timeLabel,
                'theme' => $theme->value,
                'buttonStyle' => UIButtonsMainStyle::Gray,
                'closeTheme' => UIButtonsMainTheme::Dark,
            ]
        );
    }
}
