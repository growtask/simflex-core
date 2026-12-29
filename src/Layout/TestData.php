<?php

namespace Simflex\Core\Layout;

use Simflex\Core\System\Container;

/**
 * Тестовые данные (ТД): вёрстка готова, а серверной логики для неё ещё нет. Такие секции, страницы и части секций видны
 * только в режиме разработки (devMode), как витрина /ui.
 *
 * Секция - LayoutBlock::TEST_DATA, страница - ContentTemplate::$isTestData
 */
class TestData
{
    public static function isVisible(): bool
    {
        return (bool)(Container::getConfig()->devMode ?? false);
    }
}
