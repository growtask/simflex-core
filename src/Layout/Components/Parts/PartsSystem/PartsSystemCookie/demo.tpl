<?php

/**
 * Демо Cookie: вид default и settings, позиция bottom и top (витрина Layout\LayoutShowcase).
 * Плашки выведены в потоке страницы (inline); размеры Figma задаёт ширина окна
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemCookie\PartsSystemCookiePosition;
use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemCookie\PartsSystemCookieState;
use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemCookie\PartsSystemCookieTheme;
use Simflex\Core\Layout\Components\Parts\PartsSystem\PartsSystemCookie\Layout as Cookie;

$cookieTheme = PartsSystemCookieTheme::from($theme);

?>
<?php foreach (PartsSystemCookieState::cases() as $state): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $state->name ?></h3>
    <div class="ui-showcase__row">
        <?= Cookie::drawPartsSystemCookie(state: $state, theme: $cookieTheme, inline: true) ?>
    </div>
<?php endforeach; ?>

<?php foreach (PartsSystemCookiePosition::cases() as $position): ?>
    <h3 class="ui-showcase__subtitle ui-m">Позиция <?= $position->name ?>, без ссылки на политику</h3>
    <div class="ui-showcase__row">
        <?= Cookie::drawPartsSystemCookie(theme: $cookieTheme, position: $position, policyUrl: '', inline: true) ?>
    </div>
<?php endforeach; ?>
