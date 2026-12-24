<?php

namespace Simflex\Core\Layout\Components\Info\InfoFaq\InfoFaqMain;

use Simflex\Core\Layout\LayoutBase;

/**
 * Вопросы и ответы (Figma: FAQ/main): группы с заголовком и вопросами-аккордеонами UI/UIAccordion/UIAccordionMain (filled; m, на
 * планшете и телефоне — размер s), между группами линия. На широких экранах вопросы группы стоят в две колонки,
 * на узких в одну. Пункты открываются независимо друг от друга.
 *
 * Классы-связи с Figma: .info-faq, __chapter, __title, __list, __column (coloumn), __line.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{title?:string,items?:array<int,array{title?:string,text?:string}>}> $groups Группы:
     *        title — заголовок группы (можно без него), items — вопросы: title (экранируется) и ответ text
     *        (HTML, выводится как есть — только из доверенных данных сайта)
     * @param int $headingLevel Уровень заголовка группы (вопросы внутри — всегда h3 аккордеона)
     * @param array<string,string> $attributes Атрибуты корня
     */
    public static function drawInfoFaqMain(
        array            $groups = [],
        InfoFaqMainTheme $theme = InfoFaqMainTheme::Light,
        int              $headingLevel = 2,
        string           $className = '',
        array            $attributes = [],
    ): string {
        $chapters = [];
        foreach ($groups as $group) {
            $items = array_values(array_filter(
                (array)($group['items'] ?? []),
                static fn($item): bool => is_array($item) && trim((string)($item['title'] ?? '')) !== ''
            ));
            if ($items === []) {
                continue;
            }
            $chapters[] = [
                'title' => trim((string)($group['title'] ?? '')),
                // первая колонка не короче второй; в одну колонку порядок вопросов сохраняется
                'columns' => array_chunk($items, (int)ceil(count($items) / 2)),
            ];
        }
        if ($chapters === []) {
            return '';
        }

        return static::draw(compact('chapters', 'className', 'attributes') + [
            'theme' => $theme->value,
            'headingLevel' => min(6, max(1, $headingLevel)),
        ]);
    }
}
