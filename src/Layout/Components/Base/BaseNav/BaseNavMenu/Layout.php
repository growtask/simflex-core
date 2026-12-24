<?php

namespace Simflex\Core\Layout\Components\Base\BaseNav\BaseNavMenu;

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;
use Simflex\Core\Layout\LayoutBase;

/**
 * Мобильное меню сайта (Figma nav/menu, design-base-nav.md): панель на весь экран из шапки — логотип и закрытие,
 * город, список пунктов (nav/menu-list), контакты, соцсети и кнопка. Панель — role="dialog"; открытие, ловушку
 * фокуса и блокировку прокрутки задаёт шапка (она в шаблоне), закрывает кнопка с data-sf-nav-menu-close
 */
class Layout extends LayoutBase
{
    /**
     * @param list<array<string, mixed>> $items Пункты для BaseNavMenuList::drawBaseNavMenuList()
     * @param string $location Город (вкладка с иконкой «marker»), пусто — без города
     * @param list<array{type: UILinksContactType, value: string, text?: string}> $contacts Контакты
     * @param list<array{network: UIButtonsSocialSmallNetwork, href: string}> $socials Соцсети
     * @param string $buttonText Текст кнопки, пусто — без кнопки
     * @param string $buttonLink Адрес кнопки; пусто — кнопка без перехода (открывает форму через атрибуты $buttonAttributes)
     * @param array<string, mixed> $buttonAttributes Атрибуты кнопки
     * @param string $logoHref Адрес логотипа, пусто — без логотипа
     * @param string $before HTML перед списком пунктов (после города): например, пункт «Каталог» расширения
     * @param string $after HTML после списка пунктов (перед контактами): например, кнопки «Сравнение» и «Избранное»
     */
    public static function drawBaseNavMenu(
        array            $items,
        string           $location = '',
        array            $contacts = [],
        array            $socials = [],
        string           $buttonText = '',
        string           $buttonLink = '',
        array            $buttonAttributes = [],
        string           $logoHref = '/',
        BaseNavMenuTheme $theme = BaseNavMenuTheme::Light,
        string           $label = 'Меню сайта',
        string           $closeLabel = 'Закрыть меню',
        string           $className = '',
        string           $before = '',
        string           $after = '',
    ): string {
        return static::draw(compact(
            'items',
            'location',
            'contacts',
            'socials',
            'buttonText',
            'buttonLink',
            'buttonAttributes',
            'logoHref',
            'label',
            'closeLabel',
            'className',
            'before',
            'after',
        ) + ['theme' => $theme->value]);
    }
}
