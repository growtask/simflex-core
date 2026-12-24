<?php

namespace Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainMode;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\Layout as Calendar;
use Simflex\Core\Layout\LayoutBase;

/**
 * Поле ввода (набор Figma Inputs/main и заготовки phone, email).
 *
 * - kind: phone — type="tel", маска +7 (999) 123-45-67 и счётчик цифр 0/11 (скрипт компонента, в форму уходят цифры),
 *   email — type="email", проверка при потере фокуса;
 * - error: текст ошибки под полем (aria-invalid, aria-describedby), цвет текста и сообщения — error;
 * - value: введённое значение (состояние filled);
 * - counter и maxLength: счётчик «n/max» справа в поле, лимит — атрибутом maxlength;
 * - password — type="password" и кнопка-глаз «Показать пароль» справа (aria-pressed);
 * - date, datetime, time — маска ДД.ММ.ГГГГ, ДД.ММ.ГГГГ ЧЧ:ММ, ЧЧ:ММ и кнопка календаря (Calendar под полем,
 *   aria-haspopup="dialog"); значение в поле — в этом формате, min и max — даты 'Y-m-d' в attributes;
 * - success: принятый ввод (цвет текста success);
 * - slot: HTML справа в поле (кнопка календаря и т. п.), вместо кнопки очистки.
 * Подпись снаружи — labelPos Standard, внутри поля — Inside (поднимается при вводе), без подписи — Hidden
 * (подпись остаётся для скринридера).
 */
class Layout extends LayoutBase
{
    /** Число цифр телефона с кодом страны (+7 и 10 цифр) */
    public const PHONE_DIGITS = 11;

    /**
     * @param string $id Идентификатор поля; пусто — вычисляется из названия и подписи
     * @param array<string,string> $attributes Атрибуты input (name, required, disabled, autocomplete и т. д.)
     * @param bool|null $counter Показать счётчик; null — для phone включён, для остальных выключен
     * @param int $maxLength Максимальная длина (для phone — число цифр, по умолчанию 11)
     * @param string $errorInvalid Сообщение о неверном формате (phone, email) при потере фокуса
     * @param bool $success Состояние success: ввод принят
     * @param string $slot HTML справа в поле (кнопки ButtonIcon); с ним кнопки очистки нет
     */
    public static function drawUIInputsMain(
        string               $className = '',
        string               $placeholder = '',
        string               $labelText = '',
        UIInputsMainLabelPos $labelPos = UIInputsMainLabelPos::Hidden,
        UIInputsMainStyle    $style = UIInputsMainStyle::Filled,
        UIInputsMainSize     $size = UIInputsMainSize::Medium,
        UIInputsMainTheme    $theme = UIInputsMainTheme::Light,
        string               $icon = '',
        bool                 $reset = true,
        string               $id = '',
        array                $attributes = [],
        UIInputsMainKind     $kind = UIInputsMainKind::Text,
        string               $value = '',
        string               $error = '',
        ?bool                $counter = null,
        int                  $maxLength = 0,
        string               $errorInvalid = '',
        bool                 $success = false,
        string               $slot = '',
    ): string {
        $attributes += match ($kind) {
            UIInputsMainKind::Phone => [
                'type' => 'tel',
                'inputmode' => 'tel',
                'autocomplete' => 'tel',
            ],
            UIInputsMainKind::Email => [
                'type' => 'email',
                'inputmode' => 'email',
                'autocomplete' => 'email',
                'autocapitalize' => 'off',
                'spellcheck' => 'false',
            ],
            UIInputsMainKind::Password => [
                'type' => 'password',
                'autocomplete' => 'current-password',
                'autocapitalize' => 'off',
                'spellcheck' => 'false',
            ],
            default => [],
        };
        $calendarMode = match ($kind) {
            UIInputsMainKind::Date => UICalendarMainMode::Date,
            UIInputsMainKind::DateTime => UICalendarMainMode::DateTime,
            UIInputsMainKind::Time => UICalendarMainMode::Time,
            default => null,
        };
        if ($calendarMode !== null) {
            [$mask, $hint] = match ($calendarMode) {
                UICalendarMainMode::Date => ['##.##.####', 'ДД.ММ.ГГГГ'],
                UICalendarMainMode::DateTime => ['##.##.#### ##:##', 'ДД.ММ.ГГГГ ЧЧ:ММ'],
                UICalendarMainMode::Time => ['##:##', 'ЧЧ:ММ'],
            };
            $min = (string)($attributes['min'] ?? '');
            $max = (string)($attributes['max'] ?? '');
            unset($attributes['min'], $attributes['max']);
            $attributes += [
                'inputmode' => 'numeric',
                'autocomplete' => 'off',
                'data-sf-date' => $calendarMode->value,
                'data-date-mask' => $mask,
            ];
            $placeholder = $placeholder ?: $hint;
            $isTime = $calendarMode === UICalendarMainMode::Time;
            $slot .= ButtonIcon::drawUIButtonsIconSmall(
                icon: $isTime ? 'alarm' : 'calendar',
                label: $isTime ? 'Выбрать время' : 'Выбрать дату',
                className: 'text-input__date-toggle',
                theme: UIButtonsIconSmallTheme::from($theme->value),
                attributes: ['aria-haspopup' => 'dialog', 'aria-expanded' => 'false', 'data-sf-date-toggle' => ''],
                disabled: isset($attributes['disabled']) || isset($attributes['readonly']),
            );
            $popup = '<div class="text-input__calendar" role="dialog" aria-label="'
                . ($isTime ? 'Выбор времени' : 'Выбор даты') . '" hidden>'
                . Calendar::drawUICalendarMain(
                    mode: $calendarMode,
                    theme: UICalendarMainTheme::from($theme->value),
                    min: $min,
                    max: $max,
                ) . '</div>';
        }
        if ($kind === UIInputsMainKind::Password) {
            $slot .= ButtonIcon::drawUIButtonsIconSmall(
                icon: 'eye',
                label: 'Показать пароль',
                className: 'text-input__password-toggle',
                theme: UIButtonsIconSmallTheme::from($theme->value),
                attributes: ['aria-pressed' => 'false', 'data-sf-password-toggle' => '', 'title' => ''],
            );
        }
        if ($slot !== '') {
            $reset = false;
        }
        $popup ??= '';
        if ($kind === UIInputsMainKind::Phone) {
            $attributes['data-mask'] = '+7 (###) ###-##-##';
            $maxLength = $maxLength ?: self::PHONE_DIGITS;
            $placeholder = $placeholder ?: '+7 (___) ___-__-__';
            $errorInvalid = $errorInvalid ?: 'Введите номер полностью';
        } elseif ($kind === UIInputsMainKind::Email) {
            $errorInvalid = $errorInvalid ?: 'Введите корректный email';
        }
        // подпись внутри поля поднимается по :placeholder-shown, поэтому placeholder задан всегда (пробел не виден)
        if ($labelPos === UIInputsMainLabelPos::Inside && $placeholder === '') {
            $placeholder = ' ';
        }
        $icon = $icon ?: match ($kind) {
            UIInputsMainKind::Phone => 'phone',
            UIInputsMainKind::Email => 'mail',
            default => '',
        };
        $counter ??= $kind === UIInputsMainKind::Phone;
        if ($counter && $maxLength <= 0) {
            $counter = false;
        }
        // У телефона maxlength не задаём: маска длиннее числа цифр, лимит цифр держит скрипт
        if ($maxLength > 0 && $kind !== UIInputsMainKind::Phone) {
            $attributes['maxlength'] = (string)$maxLength;
        }
        if ($id === '') {
            $id = 'text-input-' . substr(md5($kind->value . ($attributes['name'] ?? '') . $labelText . $placeholder), 0, 8);
        }
        $length = $kind === UIInputsMainKind::Phone ? strlen(preg_replace('/\D/', '', $value)) : mb_strlen($value);

        return static::draw(
            compact(
                'className',
                'placeholder',
                'labelText',
                'icon',
                'reset',
                'id',
                'value',
                'error',
                'counter',
                'maxLength',
                'length',
                'errorInvalid',
                'attributes',
                'success',
                'slot',
                'popup'
            ) + [
                'style' => $style->value,
                'labelPos' => $labelPos->value,
                'size' => $size->value,
                'theme' => $theme->value,
                'kind' => $kind->value,
            ]
        );
    }
}
