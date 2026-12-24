<?php

namespace Simflex\Core\Layout\Components\Info\InfoNav\InfoNavList;

use Simflex\Core\Layout\LayoutBase;

/**
 * Меню информационных страниц (Figma: Nav/list): страницы вкладками UI/UITabsMain (soft, s), текущая подсвечена;
 * вторая группа — ссылки с шевроном, между группами линия. Ширину задаёт место меню.
 *
 * Классы-связи с Figma: .info-nav, __list (верхняя группа и links), __line.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{text?:string,href?:string,active?:bool}> $pages Верхняя группа (без шеврона)
     * @param array<int,array{text?:string,href?:string,active?:bool}> $links Группа с шевроном (Figma links)
     * @param bool $line Линия между группами (Figma line); видна, только если есть обе
     * @param string $label Доступное имя меню
     * @param array<string,string> $attributes Атрибуты nav
     */
    public static function drawInfoNavList(
        array            $pages = [],
        array            $links = [],
        bool             $line = true,
        InfoNavListTheme $theme = InfoNavListTheme::Light,
        string           $label = 'Информационные страницы',
        string           $className = '',
        array            $attributes = [],
    ): string {
        $valid = static fn($item): bool => is_array($item)
            && trim((string)($item['text'] ?? '')) !== ''
            && (string)($item['href'] ?? '') !== '';
        $pages = array_values(array_filter($pages, $valid));
        $links = array_values(array_filter($links, $valid));
        if ($pages === [] && $links === []) {
            return '';
        }

        return static::draw(compact('pages', 'links', 'line', 'label', 'className', 'attributes') + [
            'theme' => $theme->value,
        ]);
    }
}
