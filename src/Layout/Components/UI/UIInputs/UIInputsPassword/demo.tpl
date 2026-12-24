<?php

/**
 * Демо UIInputsPassword: стиль × размер, ошибка и успех (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsPassword\Layout as UIInputsPassword;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$inputTheme = UIInputsMainTheme::from($theme);

?>
<?php foreach (UIInputsMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <?php foreach ([UIInputsMainSize::Large, UIInputsMainSize::Medium, UIInputsMainSize::Small] as $size): ?>
        <div class="ui-showcase__row">
            <span class="ui-showcase__field"><?= UIInputsPassword::drawUIInputsPassword(placeholder: 'Пароль', style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsPassword::drawUIInputsPassword(placeholder: 'Пароль', labelText: 'Подпись', labelPos: UIInputsMainLabelPos::Standard, value: 'secret123', style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsPassword::drawUIInputsPassword(placeholder: 'Пароль', value: 'secret123', error: 'Ошибка ввода', style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsPassword::drawUIInputsPassword(placeholder: 'Пароль', value: 'secret123', success: true, style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsPassword::drawUIInputsPassword(placeholder: 'Пароль', value: 'secret123', attributes: ['disabled' => 'disabled'], style: $style, size: $size, theme: $inputTheme) ?></span>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
