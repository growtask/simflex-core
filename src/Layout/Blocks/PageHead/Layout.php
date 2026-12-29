<?php

namespace Simflex\Core\Layout\Blocks\PageHead;

use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\Layout as Badge;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainSize;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Заголовок страницы» (Figma: Template, title): «Назад», h1, счётчик и место справа. На tablet и mobile «Назад»
 * по макету нет, счётчик стоит под заголовком.
 */
class Layout extends LayoutBlock
{
    protected const bool REQUIRED = true;

    /**
     * @param string $title Заголовок страницы (h1)
     * @param string $count Счётчик рядом с заголовком: «24 шт.»; пусто - нет
     * @param string $backLink Адрес кнопки «Назад» (Breadcrumbs::getParentLink()); пусто - кнопки нет
     * @param string $aside HTML справа от заголовка: переключатель вида, кнопка
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     * @return string HTML; пустая строка, если заголовка нет
     */
    public static function drawPageHead(
        string $title = '',
        string $count = '',
        string $backLink = '',
        string $aside = '',
        string $className = '',
        array  $attributes = []
    ): string {
        if ($title === '') {
            return '';
        }
        $back = $backLink === '' ? '' : Button::drawUIButtonsMain(
            text: 'Назад',
            link: $backLink,
            style: UIButtonsMainStyle::Flat,
            size: UIButtonsMainSize::Small,
            iconLeft: 'arrow-left',
        );
        $badge = $count === '' ? '' : Badge::drawUIBadgesMain(
            className: 'page-head__count',
            text: htmlspecialchars($count),
            style: UIBadgesMainStyle::Gray,
            size: UIBadgesMainSize::Small,
        );

        return static::draw(compact('title', 'back', 'badge', 'aside', 'className', 'attributes'));
    }
}
