<?php

namespace Simflex\Core\Mail;

/**
 * Табличная разметка писем: блоки столбцом и карточка. Отступы задают ячейки — margin и flex почтовые программы теряют
 */
final class EmailMarkup
{
    /** Атрибуты таблицы разметки: скринридер не объявляет её таблицей */
    public const string TABLE = 'role="presentation" cellpadding="0" cellspacing="0" border="0"';

    /**
     * Блоки друг под другом с одинаковым отступом; пустые пропускаются
     *
     * @param list<string> $blocks Готовый HTML блоков
     */
    public static function stack(array $blocks, int $gap): string
    {
        $rows = '';
        foreach ($blocks as $block) {
            if ($block === '') {
                continue;
            }
            $style = $rows === '' ? 'padding:0;' : "padding:{$gap}px 0 0;";
            $rows .= "<tr><td align=\"left\" style=\"$style\">$block</td></tr>";
        }

        return $rows === '' ? '' : '<table ' . self::TABLE . " width=\"100%\">$rows</table>";
    }

    /**
     * Белая карточка письма; на телефоне поля уменьшает класс email-card (стили в EmailPartsLayout)
     *
     * @param list<string> $blocks Готовый HTML блоков
     */
    public static function card(array $blocks, int $gap = 12): string
    {
        return '<table ' . self::TABLE . ' width="100%" bgcolor="' . EmailStyle::COLOR_CARD . '" style="background-color:'
            . EmailStyle::COLOR_CARD . ';border-radius:' . EmailStyle::RADIUS_CARD . ';"><tr>'
            . '<td class="email-card" align="left" style="padding:40px;">' . self::stack($blocks, $gap) . '</td></tr></table>';
    }

    /**
     * Заголовок и текст карточки; пустое не выводится
     *
     * @return list<string>
     */
    public static function getHeading(string $title, string $text): array
    {
        return [
            $title === '' ? '' : '<h1 style="' . EmailStyle::title() . '">' . EmailStyle::escape($title) . '</h1>',
            self::paragraph($text),
        ];
    }

    /**
     * Абзац: текст экранируется, переводы строк сохраняются
     */
    public static function paragraph(string $text): string
    {
        return $text === '' ? '' : '<p style="' . EmailStyle::text() . '">' . nl2br(EmailStyle::escape($text), false) . '</p>';
    }
}
