<?php

namespace Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsRequisites;

use Simflex\Core\Layout\LayoutBase;

/**
 * Реквизиты компании (Figma: Docs/requisites): строки «название — значение», у каждой кнопка копирования
 * (Buttons/icon-small). На телефоне название над значением. Копирует script.js.
 *
 * Классы-связи с Figma: .info-requisites, __row, __label, __value, __copy.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{label?:string,value?:string}> $rows Строки; без названия или значения не выводятся
     * @param bool $copy Кнопки копирования
     * @param array<string,string> $attributes Атрибуты блока
     */
    public static function drawInfoDocsRequisites(
        array                   $rows,
        bool                    $copy = true,
        InfoDocsRequisitesTheme $theme = InfoDocsRequisitesTheme::Light,
        string                  $className = '',
        array                   $attributes = [],
    ): string {
        $rows = array_values(array_filter($rows, static fn($row) => trim((string)($row['label'] ?? '')) !== ''
            && trim((string)($row['value'] ?? '')) !== ''));
        if ($rows === []) {
            return '';
        }

        return static::draw(compact('rows', 'copy', 'className', 'attributes') + ['theme' => $theme->value]);
    }
}
