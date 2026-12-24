<?php

namespace Simflex\Core\Layout\Components\UI\UILinks\UILinksContact;

use Simflex\Core\Layout\LayoutBase;

/**
 * Крупная ссылка-контакт: телефон, почта, любая другая ссылка (Figma: UI/links/contact)
 */
class Layout extends LayoutBase
{
    /**
     * @param string $className Дополнительные CSS-классы
     * @param string $text Видимый текст (номер или адрес); если пуст, берётся $value
     * @param string $value Номер телефона, адрес почты или адрес ссылки (для UILinksContactType::Custom)
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты ссылки
     */
    public static function drawUILinksContact(
        string       $className = '',
        string       $text = '',
        string       $value = '',
        UILinksContactType  $type = UILinksContactType::Phone,
        UILinksContactStyle $style = UILinksContactStyle::Flat,
        UILinksContactSize  $size = UILinksContactSize::Small,
        UILinksContactTheme $theme = UILinksContactTheme::Light,
        array        $attributes = []
    ): string {
        return static::draw(
            compact(
                'className',
                'attributes'
            ) + [
                'text' => $text !== '' ? $text : $value,
                'href' => static::getHref($type, $value),
                'type' => $type->value,
                'style' => $style->value,
                'size' => $size->value,
                'theme' => $theme->value,
            ]
        );
    }

    /**
     * Адрес ссылки: tel: с номером без пробелов, mailto: для почты
     */
    public static function getHref(UILinksContactType $type, string $value): string
    {
        return match ($type) {
            UILinksContactType::Phone => 'tel:' . preg_replace('/[^\d+]/', '', $value),
            UILinksContactType::Email => 'mailto:' . trim($value),
            UILinksContactType::Custom => $value,
        };
    }
}
