<?php

namespace Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsStatus;

use Simflex\Core\Layout\LayoutBase;

/**
 * Состояния списка документов (Figma: Docs/status): пусто и ошибка загрузки, ставятся на место списка карточек
 * InfoLegalCard. Разметка — Parts/PartsStates с текстами списка: у пустого серый маркер (цвета disabled) и нет кнопок,
 * у ошибки одна кнопка «Повторить».
 *
 * Классы-связи с Figma: .info-status (поверх .states).
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок; пусто — заголовок состояния
     * @param string $text Текст; пусто — текст состояния
     * @param string $retryText Подпись кнопки ошибки
     * @param string $retryLink Адрес кнопки: с ним вместо button выводится ссылка; без него сайт вешает
     *        обработчик на [data-info-retry]
     * @param array<string,string> $attributes Атрибуты блока
     */
    public static function drawInfoDocsStatus(
        InfoDocsStatusStyle $style = InfoDocsStatusStyle::Empty,
        InfoDocsStatusTheme $theme = InfoDocsStatusTheme::Light,
        string              $title = '',
        string              $text = '',
        string              $retryText = 'Повторить',
        string              $retryLink = '',
        string              $className = '',
        array               $attributes = [],
    ): string {
                return static::draw(compact('title', 'text', 'retryText', 'retryLink', 'className', 'attributes') + [
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
