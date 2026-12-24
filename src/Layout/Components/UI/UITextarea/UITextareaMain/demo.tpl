<?php

/**
 * Демо Textarea: размеры × стили × положение подписи, состояния (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\Layout as UITextareaMain;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainLabelPos;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainSize;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainState;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainStyle;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainTheme;

$textareaTheme = UITextareaMainTheme::from($theme);

?>
<?php foreach (UITextareaMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UITextareaMainStyle::cases() as $style): ?>
            <?php foreach (UITextareaMainLabelPos::cases() as $labelPos): ?>
                <?= UITextareaMain::drawUITextareaMain(
                    placeholder: $style->name,
                    labelText: $labelPos->name,
                    labelPos: $labelPos,
                    style: $style,
                    size: $size,
                    theme: $textareaTheme,
                ) ?>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Состояния</h3>
<div class="ui-showcase__row">
    <?php foreach (UITextareaMainState::cases() as $state): ?>
        <?= UITextareaMain::drawUITextareaMain(
            value: 'Текст',
            labelText: $state->name,
            message: $state === UITextareaMainState::Default ? '' : 'Сообщение: ' . $state->name,
            theme: $textareaTheme,
            state: $state,
        ) ?>
    <?php endforeach; ?>
    <?= UITextareaMain::drawUITextareaMain(
        placeholder: 'Без счётчика',
        counter: false,
        theme: $textareaTheme,
    ) ?>
    <?= UITextareaMain::drawUITextareaMain(
        placeholder: 'Отключено',
        theme: $textareaTheme,
        attributes: ['disabled' => 'disabled'],
    ) ?>
</div>
