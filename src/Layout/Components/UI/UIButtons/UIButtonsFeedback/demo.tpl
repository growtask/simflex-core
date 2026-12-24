<?php

/**
 * Демо UIButtonsFeedback: стиль × тип × активность (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback\UIButtonsFeedbackStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback\UIButtonsFeedbackTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback\UIButtonsFeedbackType;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback\Layout as UIButtonsFeedback;

$feedbackTheme = UIButtonsFeedbackTheme::from($theme);

?>
<?php foreach (UIButtonsFeedbackStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIButtonsFeedbackType::cases() as $type): ?>
            <?= UIButtonsFeedback::drawUIButtonsFeedback($type, 0, style: $style, theme: $feedbackTheme) ?>
            <?= UIButtonsFeedback::drawUIButtonsFeedback($type, 1, active: true, style: $style, theme: $feedbackTheme) ?>
        <?php endforeach; ?>
        <?= UIButtonsFeedback::drawUIButtonsFeedback(style: $style, theme: $feedbackTheme) ?>
    </div>
<?php endforeach; ?>
