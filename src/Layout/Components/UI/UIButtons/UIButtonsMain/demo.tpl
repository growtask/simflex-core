<?php

/**
 * Демо Button: размеры × стили, иконка слева и справа, загрузка, отключённая, успех и ошибка (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainIconPos;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainState;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$buttonTheme = UIButtonsMainTheme::from($theme);

$morphId = 'ui-btn-morph-' . $theme;
$run = "document.querySelectorAll('#$morphId [data-demo-morph]').forEach(function (b) { %s })";

?>
<h3 class="ui-showcase__subtitle ui-m">Загрузка и результат: спиннер по центру сжимает кнопку в круг (соседи не сдвигаются), затем success или error ~900 мс; наведение — лёгкое увеличение, нажатие — уменьшение и свечение у primary и accent</h3>
<div class="ui-showcase__row" id="<?= $morphId ?>">
    <?= Button::drawUIButtonsMain(text: 'Оформить заказ', theme: $buttonTheme, attributes: ['data-demo-morph' => '']) ?>
    <?= Button::drawUIButtonsMain(text: 'Отправить заявку', style: UIButtonsMainStyle::Accent, size: UIButtonsMainSize::Large, theme: $buttonTheme, attributes: ['data-demo-morph' => '']) ?>
    <?= Button::drawUIButtonsMain(text: 'Сохранить', style: UIButtonsMainStyle::Outline, size: UIButtonsMainSize::Small, theme: $buttonTheme, attributes: ['data-demo-morph' => '']) ?>
    <?= Button::drawUIButtonsMain(text: 'С иконкой — без морфа', iconLeft: 'check', style: UIButtonsMainStyle::Secondary, theme: $buttonTheme, attributes: ['data-demo-morph' => '']) ?>
</div>
<div class="ui-showcase__row">
    <?= Button::drawUIButtonsMain(text: 'Начать загрузку', size: UIButtonsMainSize::ExtraSmall, style: UIButtonsMainStyle::Gray, theme: $buttonTheme, attributes: ['onclick' => sprintf($run, 'SfUi.buttonLoad(b, true);')]) ?>
    <?= Button::drawUIButtonsMain(text: '→ success', size: UIButtonsMainSize::ExtraSmall, style: UIButtonsMainStyle::Flat, theme: $buttonTheme, attributes: ['onclick' => sprintf($run, "SfUi.buttonResult(b, 'success');")]) ?>
    <?= Button::drawUIButtonsMain(text: '→ error', size: UIButtonsMainSize::ExtraSmall, style: UIButtonsMainStyle::Flat, theme: $buttonTheme, attributes: ['onclick' => sprintf($run, "SfUi.buttonResult(b, 'error');")]) ?>
    <?= Button::drawUIButtonsMain(text: '→ без результата', size: UIButtonsMainSize::ExtraSmall, style: UIButtonsMainStyle::Flat, theme: $buttonTheme, attributes: ['onclick' => sprintf($run, 'SfUi.buttonLoad(b, false);')]) ?>
</div>
<?php foreach (UIButtonsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIButtonsMainStyle::cases() as $style): ?>
            <?= Button::drawUIButtonsMain(
                text: $style->name,
                icon: 'plus',
                style: $style,
                size: $size,
                theme: $buttonTheme,
            ) ?>
        <?php endforeach; ?>
        <?= Button::drawUIButtonsMain(text: 'disabled', size: $size, theme: $buttonTheme, disabled: true) ?>
    </div>
    <div class="ui-showcase__row">
        <?php /* кнопка только с иконкой (Figma icon=center): иконка без текста */ ?>
        <?php foreach (UIButtonsMainStyle::cases() as $style): ?>
            <?= Button::drawUIButtonsMain(
                iconLeft: 'plus',
                style: $style,
                size: $size,
                theme: $buttonTheme,
                attributes: ['aria-label' => $style->name],
            ) ?>
        <?php endforeach; ?>
        <?= Button::drawUIButtonsMain(iconLeft: 'plus', size: $size, theme: $buttonTheme, disabled: true, attributes: ['aria-label' => 'disabled']) ?>
        <?= Button::drawUIButtonsMain(iconLeft: 'plus', load: true, size: $size, theme: $buttonTheme, attributes: ['aria-label' => 'Загрузка']) ?>
    </div>
    <div class="ui-showcase__row">
        <?php foreach (UIButtonsMainIconPos::cases() as $iconPos): ?>
            <?php foreach (UIButtonsMainStyle::cases() as $style): ?>
                <?= Button::drawUIButtonsMain(
                    text: 'Иконка ' . $iconPos->name,
                    icon: 'arrow-right',
                    iconPos: $iconPos,
                    style: $style,
                    size: $size,
                    theme: $buttonTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
        <?= Button::drawUIButtonsMain(text: 'Загрузка', load: true, size: $size, theme: $buttonTheme) ?>
        <?php foreach (UIButtonsMainState::cases() as $state): ?>
            <?php if ($state === UIButtonsMainState::Default) { continue; } ?>
            <?= Button::drawUIButtonsMain(text: $state->name, state: $state, size: $size, theme: $buttonTheme) ?>
            <?= Button::drawUIButtonsMain(text: $state->name, icon: 'plus', state: $state, size: $size, theme: $buttonTheme) ?>
            <?= Button::drawUIButtonsMain(iconLeft: 'plus', state: $state, size: $size, theme: $buttonTheme, attributes: ['aria-label' => $state->name]) ?>
        <?php endforeach; ?>
        <?= Button::drawUIButtonsMain(text: 'Ссылка', link: '#link', size: $size, theme: $buttonTheme) ?>
    </div>
<?php endforeach; ?>
