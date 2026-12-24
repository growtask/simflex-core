<?php

namespace Simflex\Core\Layout\Components\Info\InfoLegal\InfoLegalCard;

use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка юридического документа (Figma: Legal/card): маркер UI/UIMarker/UIMarkerMain с иконкой файла, название, описание, дата и
 * стрелка. Вся карточка — ссылка; при наведении и нажатии стрелка «вверх-вправо» меняется на «вправо».
 *
 * Классы-связи с Figma: .info-legal-card, __marker (main), __text, __title, __date, __arrow.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Название документа
     * @param string $href Адрес документа; без названия или адреса карточка не выводится
     * @param string $description Короткое описание (Figma description)
     * @param string $date Строка о дате, например «Обновлено 12 окт 2025» (Figma date); сюда же формат и размер файла
     * @param string $icon Иконка спрайта в маркере
     * @param array<string,string> $attributes Атрибуты ссылки (target, download и другие)
     */
    public static function drawInfoLegalCard(
        string             $title,
        string             $href,
        string             $description = '',
        string             $date = '',
        string             $icon = 'file-check',
        InfoLegalCardTheme $theme = InfoLegalCardTheme::Light,
        string             $className = '',
        array              $attributes = [],
    ): string {
        if (trim($title) === '' || $href === '') {
            return '';
        }

        return static::draw(compact('title', 'href', 'description', 'date', 'icon', 'className', 'attributes') + [
            'theme' => $theme->value,
        ]);
    }
}
