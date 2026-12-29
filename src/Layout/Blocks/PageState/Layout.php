<?php

namespace Simflex\Core\Layout\Blocks\PageState;

use Simflex\Core\Layout\Components\Parts\PartsStates\Layout as States;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesStyle;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Состояние страницы» (Figma: Template, error и empty): пустой список, ошибка или успех вместо содержимого -
 * значок, заголовок, текст и до двух кнопок-ссылок.
 */
class Layout extends LayoutBlock
{
    protected const bool REQUIRED = true;

    /**
     * @param string $title Заголовок; пусто - стандартный для вида
     * @param string $text Текст; пусто - стандартный для вида
     * @param string $primaryText Подпись основной кнопки
     * @param string $primaryLink Адрес основной кнопки; кнопка без подписи или адреса не выводится
     * @param string $secondaryText Подпись второй кнопки
     * @param string $secondaryLink Адрес второй кнопки
     * @param PartsStatesStyle $style Вид: пусто, ошибка, предупреждение, успех, загрузка
     * @param string $icon Свой значок из спрайта; пусто - значок вида
     * @param string $titleTag Тег заголовка: h1, если другого заголовка на странице нет
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     */
    public static function drawPageState(
        string           $title = '',
        string           $text = '',
        string           $primaryText = '',
        string           $primaryLink = '',
        string           $secondaryText = '',
        string           $secondaryLink = '',
        PartsStatesStyle $style = PartsStatesStyle::Empty,
        string           $icon = '',
        string           $titleTag = 'h2',
        string           $className = '',
        array            $attributes = []
    ): string {
        $hasPrimary = $primaryText !== '' && $primaryLink !== '';
        $hasSecondary = $secondaryText !== '' && $secondaryLink !== '';
        // одна вторая кнопка становится основной: пустой основной у компонента нет
        if (!$hasPrimary && $hasSecondary) {
            [$primaryText, $primaryLink, $hasPrimary, $hasSecondary] = [$secondaryText, $secondaryLink, true, false];
        }
        // подпись кнопки компонент выводит как HTML
        $state = States::drawPartsStates(
            style: $style,
            title: $title,
            text: $text,
            buttons: $hasPrimary,
            secondaryButton: $hasSecondary,
            primaryText: htmlspecialchars($primaryText),
            primaryLink: $primaryLink,
            secondaryText: htmlspecialchars($secondaryText),
            secondaryLink: $secondaryLink,
            titleTag: $titleTag,
            icon: $icon,
        );

        return static::draw(compact('state', 'className', 'attributes'));
    }

    protected static function getFieldSchema(): array
    {
        return [
            'group' => 'Сообщение',
            'prefix' => 'page_state',
            'items' => [
                ['id' => 'title', 'name' => 'Заголовок', 'type' => static::FIELD_STRING],
                ['id' => 'text', 'name' => 'Текст', 'type' => static::FIELD_TEXT],
                ['id' => 'primaryText', 'name' => 'Основная кнопка: подпись', 'type' => static::FIELD_STRING],
                ['id' => 'primaryLink', 'name' => 'Основная кнопка: ссылка', 'type' => static::FIELD_STRING],
                ['id' => 'secondaryText', 'name' => 'Вторая кнопка: подпись', 'type' => static::FIELD_STRING],
                ['id' => 'secondaryLink', 'name' => 'Вторая кнопка: ссылка', 'type' => static::FIELD_STRING],
            ],
        ];
    }
}
