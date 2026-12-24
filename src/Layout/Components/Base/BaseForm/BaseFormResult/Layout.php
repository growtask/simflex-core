<?php

namespace Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainStyle;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Результат отправки формы (Figma: Base/Form/result): маркер, заголовок, текст и кнопка.
 * Встаёт на место формы; успех озвучивается role="status", ошибка - role="alert".
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок
     * @param string $text Описание
     * @param string $buttonText Текст кнопки, пусто - кнопки нет
     * @param bool $marker Показывать ли маркер
     * @param string $className Дополнительные CSS-классы корня
     * @param array<string,mixed> $attributes HTML-атрибуты корня
     * @param array<string,mixed> $buttonAttributes HTML-атрибуты кнопки (например, data-callback-action)
     */
    public static function drawBaseFormResult(
        string $title = '',
        string $text = '',
        string $buttonText = 'OK',
        bool $marker = true,
        BaseFormResultStyle $style = BaseFormResultStyle::Success,
        BaseFormResultType $type = BaseFormResultType::Horizontal,
        BaseFormResultTheme $theme = BaseFormResultTheme::Light,
        string $className = '',
        array $attributes = [],
        array $buttonAttributes = []
    ): string {
        $dark = $theme === BaseFormResultTheme::Dark;
        $markerHtml = $marker ? UIMarkerMain::drawUIMarkerMain(
            size: UIMarkerMainSize::Medium,
            style: $style === BaseFormResultStyle::Success ? UIMarkerMainStyle::Success : UIMarkerMainStyle::Error,
            theme: $dark ? UIMarkerMainTheme::Dark : UIMarkerMainTheme::Light,
        ) : '';
        $buttonHtml = $buttonText !== '' ? Button::drawUIButtonsMain(
            className: 'result__button',
            text: htmlspecialchars($buttonText),
            style: UIButtonsMainStyle::Primary,
            size: UIButtonsMainSize::Medium,
            theme: $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light,
            attributes: ['type' => 'button'] + $buttonAttributes,
        ) : '';

        return static::draw(
            compact('title', 'text', 'className', 'attributes', 'markerHtml', 'buttonHtml') + [
                'style' => $style->value,
                'type' => $type->value,
                'theme' => $theme->value,
            ]
        );
    }
}
