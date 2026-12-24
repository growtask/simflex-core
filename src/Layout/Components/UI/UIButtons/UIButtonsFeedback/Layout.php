<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback;

use Simflex\Core\Layout\LayoutBase;

/**
 * Кнопки «нравится» и «не нравится» (Figma Buttons/feedback): иконка и счётчик голосов. Кнопка-переключатель:
 * active ставит aria-pressed="true" и цвет бренда. Один голос от посетителя — следит за этим код страницы
 */
class Layout extends LayoutBase
{
    /**
     * @param string|int $count Число голосов рядом с иконкой; пусто — только иконка
     * @param string $label Доступное имя; пусто — «Нравится» или «Не нравится»
     * @param array<string,string> $attributes Атрибуты кнопки
     * @param string $icon Своя иконка спрайта вместо иконки типа (сердечко в комментариях)
     */
    public static function drawUIButtonsFeedback(
        UIButtonsFeedbackType  $type = UIButtonsFeedbackType::Like,
        string|int             $count = '',
        bool                   $active = false,
        UIButtonsFeedbackStyle $style = UIButtonsFeedbackStyle::Flat,
        UIButtonsFeedbackTheme $theme = UIButtonsFeedbackTheme::Light,
        string                 $label = '',
        array                  $attributes = [],
        string                 $className = '',
        string                 $icon = '',
    ): string {
        $count = (string)$count;
        $label = $label !== '' ? $label : ($type === UIButtonsFeedbackType::Like ? 'Нравится' : 'Не нравится');

        return static::draw(compact('count', 'active', 'label', 'attributes', 'className', 'icon') + [
            'type' => $type->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }
}
