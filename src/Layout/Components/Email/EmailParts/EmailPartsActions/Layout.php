<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsActions;

use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\System\ExtensionConfig;

/**
 * Кнопки под карточкой письма (Figma: E-mail/actions): «Мой аккаунт» и «Корзина» — EmailPartsButton secondary в равных
 * колонках, на телефоне друг под другом
 */
class Layout extends LayoutBase
{
    /** Расширение => кнопка на его страницу: без расширения страницы на сайте нет */
    private const array EXTENSION_ACTIONS = [
        'user' => ['text' => 'Мой аккаунт', 'href' => '/user'],
        'ecom' => ['text' => 'Корзина', 'href' => '/cart'],
    ];

    /**
     * @param list<array{text: string, href: string}>|null $actions Кнопки; null — страницы установленных расширений
     */
    public static function drawEmailPartsActions(?array $actions = null): string
    {
        $actions ??= static::getExtensionActions();

        return $actions ? static::draw(['actions' => $actions]) : '';
    }

    /**
     * @return list<array{text: string, href: string}>
     */
    protected static function getExtensionActions(): array
    {
        $names = array_column(ExtensionConfig::getAll(), 'name');

        return array_values(array_filter(
            self::EXTENSION_ACTIONS,
            static fn(string $name): bool => in_array($name, $names, true),
            ARRAY_FILTER_USE_KEY
        ));
    }
}
