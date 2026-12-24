<?php

/**
 * Демо UIInputsDate: стиль × размер, ошибка и успех (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsDate\Layout as UIInputsDate;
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
            <span class="ui-showcase__field"><?= UIInputsDate::drawUIInputsDate( style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsDate::drawUIInputsDate( labelText: 'Подпись', labelPos: UIInputsMainLabelPos::Standard, value: '24.11.2026', style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsDate::drawUIInputsDate( value: '24.11.2026', error: 'Ошибка ввода', style: $style, size: $size, theme: $inputTheme) ?></span>
            <span class="ui-showcase__field"><?= UIInputsDate::drawUIInputsDate( value: '24.11.2026', success: true, style: $style, size: $size, theme: $inputTheme) ?></span>

            <span class="ui-showcase__field"><?= UIInputsDate::drawUIInputsDate( value: '24.11.2026', attributes: ['disabled' => 'disabled'], style: $style, size: $size, theme: $inputTheme) ?></span>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
