<?php

namespace Simflex\Core\Layout\Components\UI\Navigation\NavigationContents;

use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Link\LinkMain\Layout as Link;
use Simflex\Core\Layout\Components\UI\Link\LinkMain\LinkMainSize;
use Simflex\Core\Layout\Components\UI\Link\LinkMain\LinkMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Навигация по статье, оглавление (Figma Interactive/navigation): серый блок с заголовком, ссылками на якоря заголовков
 * (Link flat) и кнопкой «Скрыть» / «Показать». script.js: сворачивание и подсветка ссылки раздела, который сейчас
 * на экране (aria-current="location").
 * Полоса прокрутки над блоком из макета не делается: ссылки в колонке переносятся и горизонтальной прокрутки нет.
 *
 * Классы-связи с Figma: .navigation-contents, __title, __links, __toggle.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{text?:string,href?:string}> $links Ссылки: text и href (якорь #id заголовка)
     * @param bool $open Ссылки показаны (Figma active on); false - скрыты (off)
     */
    public static function drawNavigationContents(
        array                   $links = [],
        string                  $title = '',
        bool                    $open = true,
        string                  $showText = 'Показать',
        string                  $hideText = 'Скрыть',
        NavigationContentsTheme $theme = NavigationContentsTheme::Light,
        string                  $className = '',
        array                   $attributes = [],
    ): string {
        $items = [];
        foreach ($links as $link) {
            $text = is_array($link) ? trim((string)($link['text'] ?? '')) : '';
            if ($text === '') {
                continue;
            }
            $items[] = Link::drawLinkMain(
                text: $text,
                href: (string)($link['href'] ?? '#'),
                size: LinkMainSize::Large,
                theme: LinkMainTheme::from($theme->value),
            );
        }
        if ($items === []) {
            return '';
        }

        $toggle = Button::drawButtonMain(
            className: 'navigation-contents__toggle',
            text: $open ? $hideText : $showText,
            style: ButtonMainStyle::Flat,
            size: ButtonMainSize::Small,
            theme: ButtonMainTheme::from($theme->value),
            attributes: [
                'data-navigation-contents-toggle' => '',
                'data-show' => $showText,
                'data-hide' => $hideText,
                'aria-expanded' => $open ? 'true' : 'false',
            ],
            iconRight: 'chevron-m-down',
        );

        return static::draw(compact('items', 'title', 'open', 'toggle', 'className', 'attributes') + ['theme' => $theme->value]);
    }
}
