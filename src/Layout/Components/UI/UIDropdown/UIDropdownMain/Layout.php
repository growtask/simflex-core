<?php

namespace Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain;

use Simflex\Core\Layout\LayoutBase;

/**
 * Выпадающий список (Figma Dropdown/main, Dropdown/input, design-ui-dropdown.md).
 *
 * drawUIDropdownMainSelect() — поле-селект: кнопка с выбранным значением и шевроном, панель вариантов (listbox) со
 * скрытым полем формы, поиск по вариантам. drawUIDropdownMainMenu() — меню действий под своей кнопкой (menu).
 * Панель на 8 px от кнопки, не уже её, открывается вверх, если снизу нет места; стрелки, Enter, Esc, ввод
 * буквы — переход к пункту, клик снаружи закрывает (script.js). Выбор в селекте — событие change на скрытом поле
 */
class Layout extends LayoutBase
{
    private static int $counter = 0;

    /**
     * @param string $name Имя поля формы
     * @param array<int|string, string> $options Значение => подпись (экранируется)
     * @param string|int|null $value Выбранное значение; null — ничего не выбрано (виден placeholder)
     * @param bool $search Поле поиска по вариантам над списком
     * @param array<string,string> $attributes Атрибуты кнопки-поля (aria-label, если нет подписи рядом)
     * @param string $searchUrl Поиск вариантов на сервере: GET <searchUrl>?text=<строка> (адрес с ? и без), ответ JSON [{id, name}] или {items: […]}
     *        заменяет список (поиск включается сам)
     * @param array<string,string> $inputAttributes Атрибуты скрытого поля (onchange, data-*): выбор — событие change
     * @param bool $scroll Figma scroll: список ограничен по высоте и прокручивается (по умолчанию); false — панель
     *        растёт по числу вариантов, без прокрутки (для коротких списков)
     */
    public static function drawUIDropdownMainSelect(
        string          $name,
        array           $options,
        string|int|null $value = null,
        string          $placeholder = 'Выберите',
        UIDropdownMainSize    $size = UIDropdownMainSize::Medium,
        UIDropdownMainTheme   $theme = UIDropdownMainTheme::Light,
        bool            $search = false,
        bool            $disabled = false,
        string          $id = '',
        string          $className = '',
        array           $attributes = [],
        string          $searchUrl = '',
        array           $inputAttributes = [],
        bool            $scroll = true,
    ): string {
        $id = $id !== '' ? $id : 'sf-dropdown-' . ++self::$counter;
        $search = $search || $searchUrl !== '';
        $value = $value === null ? null : (string)$value;
        $selectedLabel = $value !== null && array_key_exists($value, $options) ? $options[$value] : null;

        return static::draw(['view' => 'select'] + compact(
            'name',
            'options',
            'value',
            'selectedLabel',
            'placeholder',
            'search',
            'disabled',
            'id',
            'className',
            'attributes',
            'searchUrl',
            'inputAttributes',
            'scroll'
        ) + ['size' => $size->value, 'theme' => $theme->value]);
    }

    /**
     * @param string $trigger HTML кнопки, открывающей меню (Button, ButtonIcon)
     * @param list<array{text: string, link?: string, icon?: string, attributes?: array<string,string>,
     *        disabled?: bool, active?: bool}> $items Пункты: ссылка или кнопка (обработчик — по attributes, например
     *        data-action); active — выбранный пункт (меню выбора: «где искать» и т. п.)
     * @param UIDropdownMainAlign $align Left — пункты по левому краю (длинные тексты), Center — по центру
     * @param string $side Край кнопки, по которому выровнена панель: left или right
     */
    public static function drawUIDropdownMainMenu(
        string           $trigger,
        array            $items,
        UIDropdownMainSize     $size = UIDropdownMainSize::Small,
        UIDropdownMainTheme    $theme = UIDropdownMainTheme::Light,
        UIDropdownMainAlign    $align = UIDropdownMainAlign::Left,
        UIDropdownMainPosition $position = UIDropdownMainPosition::Bottom,
        string           $side = 'right',
        string           $label = 'Действия',
        string           $className = '',
    ): string {
        $id = 'sf-dropdown-' . ++self::$counter;
        // кнопке — роль кнопки меню
        $trigger = (string)preg_replace(
            '/^(\s*<[a-z][a-z0-9-]*)/i',
            '$1 aria-haspopup="menu" aria-expanded="false" aria-controls="' . $id . '-panel" data-sf-dropdown-trigger',
            $trigger,
            1
        );

        return static::draw(['view' => 'menu'] + compact('trigger', 'items', 'label', 'id', 'side', 'className') + [
            'size' => $size->value,
            'theme' => $theme->value,
            'align' => $align->value,
            'position' => $position->value,
        ]);
    }
}
