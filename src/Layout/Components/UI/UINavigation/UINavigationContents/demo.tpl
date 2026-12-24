<?php

/**
 * Демо UINavigationContents (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationContents\UINavigationContentsTheme;
use Simflex\Core\Layout\Components\UI\UINavigation\UINavigationContents\Layout as Demo;

$theme = UINavigationContentsTheme::from($theme);
$links = [
    ['text' => 'Ссылка', 'href' => '#navigation-contents-1'],
    ['text' => 'Ссылка', 'href' => '#navigation-contents-2'],
    ['text' => 'Ссылка', 'href' => '#navigation-contents-3'],
    ['text' => 'Ссылка', 'href' => '#navigation-contents-4'],
];
?>
<h3 class="ui-showcase__subtitle ui-m">Ссылки показаны (колонка 700)</h3>
<div style="width: 700px">
    <?= Demo::drawUINavigationContents($links, 'Заголовок', true, theme: $theme) ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Ссылки скрыты</h3>
<div style="width: 700px">
    <?= Demo::drawUINavigationContents($links, 'Заголовок', false, theme: $theme) ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Колонка 382 (телефон)</h3>
<div style="width: 382px">
    <?= Demo::drawUINavigationContents($links, 'Заголовок', true, theme: $theme) ?>
</div>
