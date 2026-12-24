<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall;

use Simflex\Core\Layout\LayoutBase;

/**
 * Маленькая квадратная ссылка на соцсеть (Figma: UI/buttons/social-small)
 */
class Layout extends LayoutBase
{
    /**
     * @param string $className Дополнительные CSS-классы
     * @param string $href Адрес страницы в соцсети
     * @param string $label Доступное имя ссылки; если пусто, берётся название сети
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты ссылки
     */
    public static function drawUIButtonsSocialSmall(
        UIButtonsSocialSmallNetwork $network,
        string        $href = '',
        string        $className = '',
        string        $label = '',
        UIButtonsSocialSmallStyle   $style = UIButtonsSocialSmallStyle::Default,
        UIButtonsSocialSmallSize    $size = UIButtonsSocialSmallSize::Medium,
        UIButtonsSocialSmallTheme   $theme = UIButtonsSocialSmallTheme::Light,
        bool          $external = true,
        array         $attributes = []
    ): string {
        return static::draw(
            compact(
                'className',
                'href',
                'external',
                'attributes'
            ) + [
                'label' => $label !== '' ? $label : static::getNetworkTitle($network),
                'network' => $network->value,
                'style' => $style->value,
                'size' => $size->value,
                'theme' => $theme->value,
            ]
        );
    }

    /**
     * Название сети для доступного имени ссылки
     */
    public static function getNetworkTitle(UIButtonsSocialSmallNetwork $network): string
    {
        return match ($network) {
            UIButtonsSocialSmallNetwork::Figma => 'Figma',
            UIButtonsSocialSmallNetwork::Google => 'Google',
            UIButtonsSocialSmallNetwork::Instagram => 'Instagram',
            UIButtonsSocialSmallNetwork::Max => 'Max',
            UIButtonsSocialSmallNetwork::Rutube => 'Rutube',
            UIButtonsSocialSmallNetwork::Telegram => 'Telegram',
            UIButtonsSocialSmallNetwork::Vkontakte => 'VK',
            UIButtonsSocialSmallNetwork::Whatsapp => 'WhatsApp',
            UIButtonsSocialSmallNetwork::Yandex => 'Яндекс',
            UIButtonsSocialSmallNetwork::YandexZen => 'Дзен',
            UIButtonsSocialSmallNetwork::Youtube => 'YouTube',
        };
    }
}
