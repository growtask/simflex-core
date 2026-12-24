<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMenu;

use Simflex\Core\Layout\LayoutBase;

/**
 * Кнопка меню (набор Figma Buttons/menu): иконка, подпись и бейдж-счётчик — пункт навигации панелей.
 */
class Layout extends LayoutBase
{
    /**
     * @param string              $className Дополнительные CSS-классы (класс active — текущий раздел)
     * @param string              $text Подпись
     * @param string              $link Адрес: с ним выводится ссылка a, иначе button
     * @param string              $icon Иконка: имя из спрайта или HTML <svg…>; пусто — без иконки
     * @param string              $badge Бейдж-счётчик; пусто — без бейджа
     * @param UIButtonsMenuStyle     $style Стиль: flat, secondary
     * @param UIButtonsMenuSize      $size Размер (у s подпись скрыта)
     * @param UIButtonsMenuTheme     $theme Тема
     * @param array<string,mixed> $attributes HTML-атрибуты корня (disabled, type …)
     */
    public static function drawUIButtonsMenu(
        string          $className = '',
        string          $text = '',
        string          $link = '',
        string          $icon = 'true',
        string          $badge = '',
        UIButtonsMenuStyle $style = UIButtonsMenuStyle::Flat,
        UIButtonsMenuSize  $size = UIButtonsMenuSize::Medium,
        UIButtonsMenuTheme $theme = UIButtonsMenuTheme::Light,
        array           $attributes = [],
        UIButtonsMenuDirection $direction = UIButtonsMenuDirection::Vertical
    ): string {
        return static::draw(
            compact(
                'className',
                'text',
                'link',
                'icon',
                'badge',
                'attributes'
            ) + [
                'style' => $style->value,
                'direction' => $direction->value,
                'size' => $size->value,
                'theme' => $theme->value,
            ]
        );
    }
}
