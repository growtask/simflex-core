<?php

/**
 * Демо BaseModalMain: размеры xs–l, окно с подтверждением, без текста и подвала (витрина Layout\LayoutShowcase).
 * Окна показаны в потоке страницы (inline), на сайте окно скрыто и открывается по data-modal
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\Layout as BaseModalMain;
use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\BaseModalMainSize;
use Simflex\Core\Layout\Components\Base\BaseModal\BaseModalMain\BaseModalMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$theme = BaseModalMainTheme::from($theme);
$buttonTheme = UIButtonsMainTheme::from($theme->value);
$footer = Button::drawUIButtonsMain(
    text: 'Отмена',
    style: UIButtonsMainStyle::Gray,
    size: UIButtonsMainSize::Medium,
    theme: $buttonTheme,
) . Button::drawUIButtonsMain(
    text: 'Подтвердить',
    style: UIButtonsMainStyle::Primary,
    size: UIButtonsMainSize::Medium,
    theme: $buttonTheme,
);

?>
<?php foreach (BaseModalMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row" style="display: block;">
        <?= BaseModalMain::drawBaseModalMain(
            id: 'demo-modal-' . $size->value,
            title: 'Заголовок окна',
            text: 'Короткий текст под заголовком объясняет, что нужно сделать.',
            content: '<p>Любое содержимое: форма, список, результат.</p>',
            footer: $footer,
            size: $size,
            theme: $theme,
            inline: true,
        ) ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Подтверждение (alertdialog)</h3>
<div class="ui-showcase__row" style="display: block;">
    <?= BaseModalMain::drawBaseModalMain(
        id: 'demo-modal-alert',
        title: 'Удалить запись?',
        text: 'Действие нельзя отменить.',
        footer: $footer,
        theme: $theme,
        alert: true,
        inline: true,
    ) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Только заголовок и содержимое</h3>
<div class="ui-showcase__row" style="display: block;">
    <?= BaseModalMain::drawBaseModalMain(
        id: 'demo-modal-bare',
        title: 'Только заголовок',
        content: '<p>Окно без текста и подвала.</p>',
        size: BaseModalMainSize::Small,
        theme: $theme,
        inline: true,
    ) ?>
</div>
