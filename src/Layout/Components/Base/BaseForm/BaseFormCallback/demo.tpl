<?php

/**
 * Демо BaseFormCallback: раскладки grid и stack, состояния, набор полей (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackLayout;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackState;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackTheme;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\Layout as BaseFormCallback;

$theme = BaseFormCallbackTheme::from($theme);
$values = ['name' => 'Иван', 'phone' => '+7 999 123-45-67', 'email' => 'ivan@example.com', 'comment' => 'Хочу узнать цену'];
$errors = ['phone' => 'Введите номер телефона', 'consent' => 'Нужно согласие на обработку данных'];

?>
<?php foreach (BaseFormCallbackLayout::cases() as $layout): ?>
    <?php foreach (BaseFormCallbackState::cases() as $state): ?>
        <h3 class="ui-showcase__subtitle ui-m"><?= $layout->name ?> · <?= $state->name ?></h3>
        <div class="ui-showcase__row" style="display: block; max-width: 760px;">
            <?= BaseFormCallback::drawBaseFormCallback(
                layout: $layout,
                state: $state,
                theme: $theme,
                values: $state === BaseFormCallbackState::Default ? [] : $values,
                errors: $errors,
                guard: false,
            ) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Только телефон, без согласия</h3>
<div class="ui-showcase__row" style="display: block; max-width: 760px;">
    <?= BaseFormCallback::drawBaseFormCallback(
        name: false,
        email: false,
        comment: false,
        consent: false,
        submitText: 'Перезвоните мне',
        theme: $theme,
        guard: false,
    ) ?>
</div>
