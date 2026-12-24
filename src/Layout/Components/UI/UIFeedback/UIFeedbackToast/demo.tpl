<?php

/**
 * Демо Toast: стили × ширина, с иконкой, действием и таймером, вызов sfToast (витрина Layout\LayoutShowcase).
 * Тосты не зависят от темы, поэтому выводятся один раз, в светлой теме
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackToast\Layout as Toast;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackToast\UIFeedbackToastStyle;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackToast\UIFeedbackToastWidth;

if ($theme !== 'light') {
    return;
}

?>
<?php foreach (UIFeedbackToastWidth::cases() as $width): ?>
    <h3 class="ui-showcase__subtitle ui-m">Ширина: <?= $width->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIFeedbackToastStyle::cases() as $style): ?>
            <?= Toast::drawUIFeedbackToast('Только текст', $style, $width) ?>
            <?= Toast::drawUIFeedbackToast('С иконкой', $style, $width, icon: true) ?>
            <?= Toast::drawUIFeedbackToast(
                'Изменения сохранены',
                $style,
                $width,
                icon: true,
                actionText: 'Отменить',
                timer: true,
                timeout: 600000,
            ) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Вызов sfToast</h3>
<div class="ui-showcase__row">
    <?php foreach (UIFeedbackToastStyle::cases() as $style): ?>
        <?= Button::drawUIButtonsMain(
            text: 'sfToast ' . $style->value,
            style: UIButtonsMainStyle::Secondary,
            size: UIButtonsMainSize::Small,
            attributes: ['data-ui-toast' => $style->value],
        ) ?>
    <?php endforeach; ?>
</div>
<?= Toast::drawUIFeedbackToastStack() ?>
<script>
    document.querySelectorAll('[data-ui-toast]').forEach((button) => {
        button.addEventListener('click', () => window.sfToast('Тост ' + button.dataset.uiToast, {
            type: button.dataset.uiToast,
            action: {text: 'Повторить', onClick: () => {}},
        }));
    });
</script>
