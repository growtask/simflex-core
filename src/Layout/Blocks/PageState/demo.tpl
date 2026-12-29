<?php

/**
 * Демо секции «Состояние страницы»: ошибка с двумя кнопками, пустой список с одной (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\PageState\Layout as PageState;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesStyle;

?>
<?= PageState::drawPageState(
    title: 'Страница не найдена',
    text: 'Возможно, она была удалена или перемещена',
    primaryText: 'Главная',
    primaryLink: '/',
    secondaryText: 'Каталог',
    secondaryLink: '/catalog',
    style: PartsStatesStyle::Error,
) ?>
<?= PageState::drawPageState(title: 'Здесь пока пусто', primaryText: 'Главная', primaryLink: '/') ?>
