<?php

namespace Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsMeta;

use Simflex\Core\Layout\LayoutBase;

/**
 * Шапка документа (Figma: Docs/meta): полоса прочтения, предупреждение об архивной версии, факты (версия, действует с,
 * обновлено) и действия «Скачать PDF» и «Печать». На телефоне у «Скачать PDF» остаётся только иконка.
 * PDF готовит сайт (здесь только ссылка), печать — window.print() (script.js).
 *
 * Классы-связи с Figma: .info-meta, __facts, __fact, __actions, __download, __print.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $version Номер версии
     * @param string $effective Дата вступления в силу, например «1 марта 2026»
     * @param string $updated Дата обновления; пустые факты не выводятся
     * @param string $pdfLink Адрес PDF; без него кнопки «Скачать PDF» нет
     * @param bool $print Кнопка «Печать»
     * @param InfoDocsMetaState $state Archive добавляет предупреждение (Figma state=archive)
     * @param string $archiveText Строка предупреждения, например «Актуальная версия действует с 1 марта 2026.»
     * @param string $currentLink Адрес действующей версии: кнопка в предупреждении
     * @param bool $progress Полоса прочтения (UI/UINavigation/UINavigationProgress)
     * @param string $progressTarget CSS-селектор документа; пусто — вся страница
     * @param bool $progressFixed Закрепить полосу у верхнего края окна; false — над шапкой, как в макете
     * @param array<string,string> $attributes Атрибуты блока
     */
    public static function drawInfoDocsMeta(
        string            $version = '',
        string            $effective = '',
        string            $updated = '',
        string            $pdfLink = '',
        bool              $print = true,
        InfoDocsMetaState $state = InfoDocsMetaState::Current,
        string            $archiveText = '',
        string            $currentLink = '',
        bool              $progress = true,
        string            $progressTarget = '',
        bool              $progressFixed = true,
        InfoDocsMetaTheme $theme = InfoDocsMetaTheme::Light,
        string            $className = '',
        array             $attributes = [],
    ): string {
        $facts = array_filter(['Версия' => $version, 'Действует с' => $effective, 'Обновлено' => $updated], 'strlen');

        return static::draw(compact('facts', 'pdfLink', 'print', 'archiveText', 'currentLink', 'progress', 'progressTarget', 'progressFixed', 'className', 'attributes') + [
            'archive' => $state === InfoDocsMetaState::Archive,
            'theme' => $theme->value,
        ]);
    }
}
