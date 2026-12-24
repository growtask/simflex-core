<?php

/**
 * Демо TextInput: размеры × стили, положение подписи, виды поля, ошибка, успех, счётчик, иконка
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$inputTheme = UIInputsMainTheme::from($theme);

$nextId = static function () use ($theme): string {
    static $n = [];
    $n[$theme] = ($n[$theme] ?? 0) + 1;

    return 'ui-input-' . $theme . '-' . $n[$theme];
};

?>
<?php foreach (UIInputsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIInputsMainStyle::cases() as $style): ?>
            <?php foreach (UIInputsMainLabelPos::cases() as $labelPos): ?>
                <?= TextInput::drawUIInputsMain(
                    id: $nextId(),
                    placeholder: $style->name,
                    labelText: $labelPos->name,
                    labelPos: $labelPos,
                    style: $style,
                    size: $size,
                    theme: $inputTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Виды поля (kind)</h3>
<div class="ui-showcase__row">
    <?php foreach (UIInputsMainKind::cases() as $kind): ?>
        <?= TextInput::drawUIInputsMain(
            id: $nextId(),
            placeholder: $kind->name,
            labelText: $kind->name,
            labelPos: UIInputsMainLabelPos::Standard,
            theme: $inputTheme,
            kind: $kind,
        ) ?>
    <?php endforeach; ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Состояния</h3>
<div class="ui-showcase__row">
    <?= TextInput::drawUIInputsMain(
        id: $nextId(),
        labelText: 'Подпись внутри',
        labelPos: UIInputsMainLabelPos::Inside,
        theme: $inputTheme,
        icon: 'check',
        counter: true,
        maxLength: 50,
    ) ?>
    <?= TextInput::drawUIInputsMain(
        id: $nextId(),
        labelText: 'Подпись внутри',
        labelPos: UIInputsMainLabelPos::Inside,
        theme: $inputTheme,
        icon: 'check',
        value: 'Текст',
        counter: true,
        maxLength: 50,
    ) ?>
    <?= TextInput::drawUIInputsMain(id: $nextId(), placeholder: 'Пусто', theme: $inputTheme) ?>
    <?= TextInput::drawUIInputsMain(id: $nextId(), placeholder: 'С иконкой', theme: $inputTheme, icon: 'search') ?>
    <?= TextInput::drawUIInputsMain(id: $nextId(), placeholder: 'Значение', theme: $inputTheme, value: 'Значение') ?>
    <?= TextInput::drawUIInputsMain(id: $nextId(), placeholder: 'Email', theme: $inputTheme, value: 'admin@', error: 'Неверный email') ?>
    <?= TextInput::drawUIInputsMain(id: $nextId(), placeholder: 'Логин', theme: $inputTheme, value: 'admin', success: true) ?>
    <?= TextInput::drawUIInputsMain(
        id: $nextId(),
        placeholder: 'Со счётчиком',
        theme: $inputTheme,
        value: 'Текст',
        counter: true,
        maxLength: 50,
    ) ?>
    <?= TextInput::drawUIInputsMain(
        id: $nextId(),
        placeholder: 'Отключено',
        theme: $inputTheme,
        attributes: ['disabled' => 'disabled'],
    ) ?>
</div>
