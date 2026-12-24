<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsTags;

use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\Layout as UITagsMain;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainSize;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainStyle;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле тегов (Figma Inputs/tags, design-ui-inputs.md): поле с подсказками и ряд удаляемых тегов (Tag secondary s
 * с крестиком) под ним. Выбранные значения — в скрытом поле name через запятую (событие change). Подсказки —
 * варианты options или поиск на сервере: GET <searchUrl>?text=<строка> (адрес с ? и без), ответ [{id, name}] или {items: […]}; allowNew — Enter
 * добавляет введённый текст как значение. Клавиатура: стрелки по подсказкам, Enter — выбрать, Esc — закрыть
 * подсказки, Backspace в пустом поле — удалить последний тег (script.js)
 */
class Layout extends LayoutBase
{
    private static int $counter = 0;

    /**
     * @param array<int|string, string> $selected Выбранные: значение => подпись (подпись экранируется)
     * @param array<int|string, string> $options Подсказки: значение => подпись
     * @param string $label Доступное имя поля
     * @param array<string,string> $attributes Атрибуты корня
     */
    public static function drawUIInputsTags(
        string            $name,
        array             $selected = [],
        array             $options = [],
        string            $searchUrl = '',
        bool              $allowNew = false,
        string            $placeholder = 'Начните вводить',
        string            $label = '',
        UIInputsTagsTheme $theme = UIInputsTagsTheme::Light,
        bool              $disabled = false,
        string            $id = '',
        string            $className = '',
        array             $attributes = [],
    ): string {
        $id = $id !== '' ? $id : 'sf-tags-input-' . ++self::$counter;
        $tag = fn(string|int $value, string $text) => UITagsMain::drawUITagsMain(
            className: 'tags-input__tag',
            text: htmlspecialchars($text),
            style: UITagsMainStyle::Secondary,
            size: UITagsMainSize::Small,
            theme: UITagsMainTheme::from($theme->value),
            attributes: ['data-value' => (string)$value],
            close: !$disabled,
            closeLabel: 'Удалить ' . $text,
        );
        $option = fn(string|int $value, string $text) => Tab::drawUITabsMain(
            className: 'tags-input__option',
            text: htmlspecialchars($text),
            style: UITabsMainStyle::Flat,
            size: UITabsMainSize::Small,
            theme: UITabsMainTheme::from($theme->value),
            attributes: ['role' => 'option', 'data-value' => (string)$value, 'tabindex' => '-1'],
        );
        $tags = '';
        foreach ($selected as $value => $text) {
            $tags .= $tag($value, (string)$text);
        }
        $optionsHtml = '';
        foreach ($options as $value => $text) {
            $optionsHtml .= $option($value, (string)$text);
        }
        $field = TextInput::drawUIInputsMain(
            className: 'tags-input__field',
            placeholder: $placeholder,
            style: UIInputsMainStyle::Filled,
            size: UIInputsMainSize::Small,
            theme: UIInputsMainTheme::from($theme->value),
            icon: $searchUrl !== '' ? 'search' : '',
            reset: false,
            id: $id . '-text',
            attributes: [
                'role' => 'combobox',
                'aria-autocomplete' => 'list',
                'aria-expanded' => 'false',
                'aria-controls' => $id . '-list',
                'aria-label' => $label !== '' ? $label : $placeholder,
                'autocomplete' => 'off',
                'data-sf-tags-text' => '',
            ] + ($disabled ? ['disabled' => 'disabled'] : []),
        );

        return static::draw(compact(
            'name',
            'id',
            'className',
            'attributes',
            'searchUrl',
            'allowNew',
            'field',
            'tags',
            'disabled'
        ) + [
            'value' => implode(',', array_keys($selected)),
            'options' => $optionsHtml,
            'tagTemplate' => $tag('', ''),
            'optionTemplate' => $option('', ''),
            'theme' => $theme->value,
        ]);
    }
}
