<?php

/**
 * Демо PhoneInput: размеры × стили, страны, подпись, ошибка, отключённое поле (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\Layout as PhoneInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPhone\UIInputsPhoneCountry;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$inputTheme = UIInputsMainTheme::from($theme);

$nextId = static function () use ($theme): string {
    static $n = [];
    $n[$theme] = ($n[$theme] ?? 0) + 1;

    return 'ui-phone-' . $theme . '-' . $n[$theme];
};

?>
<?php foreach (UIInputsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIInputsMainStyle::cases() as $style): ?>
            <?= PhoneInput::drawUIInputsPhone(id: $nextId(), style: $style, size: $size, theme: $inputTheme) ?>
            <?= PhoneInput::drawUIInputsPhone(id: $nextId(), value: '79161234567', style: $style, size: $size, theme: $inputTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Страны</h3>
<div class="ui-showcase__row">
    <?php foreach (UIInputsPhoneCountry::cases() as $country): ?>
        <?= PhoneInput::drawUIInputsPhone(
            name: 'ui_phone_' . $country->value . '_' . $theme,
            value: $country->dial() . '123456789',
            country: $country,
            theme: $inputTheme,
            id: $nextId(),
        ) ?>
    <?php endforeach; ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Подпись и состояния</h3>
<div class="ui-showcase__row">
    <?= PhoneInput::drawUIInputsPhone(
        id: $nextId(),
        labelText: 'Телефон',
        labelPos: UIInputsMainLabelPos::Standard,
        theme: $inputTheme,
    ) ?>
    <?= PhoneInput::drawUIInputsPhone(id: $nextId(), value: '7916123', error: 'Введите номер полностью', theme: $inputTheme) ?>
    <?= PhoneInput::drawUIInputsPhone(id: $nextId(), value: '79161234567', success: true, theme: $inputTheme) ?>
    <?= PhoneInput::drawUIInputsPhone(
        id: $nextId(),
        value: '79161234567',
        theme: $inputTheme,
        attributes: ['disabled' => 'disabled'],
    ) ?>
</div>
