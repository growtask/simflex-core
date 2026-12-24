<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$classes = ['header-timer', "header-timer-theme_{$data['theme']}", $data['className'] ?? ''];
$hasButton = $data['buttonText'] !== '' && $data['buttonLink'] !== '';
$key = htmlspecialchars($data['key']);
$attributes = ($data['attributes'] ?? []) + [
    'role' => 'region',
    'aria-label' => $data['label'],
    'data-header-banner' => $data['key'],
    'data-header-timer' => '',
    'data-ends-at' => (string)(int)$data['endsAt'],
    'data-now' => (string)(int)$data['now'],
    'data-time-label' => $data['timeLabel'],
] + ($data['remember'] ? [] : ['data-remember' => '0']);
[$days, $hours, $minutes, $seconds] = $data['parts'];
$pad = static fn(int $value): string => str_pad((string)$value, 2, '0', STR_PAD_LEFT);
?>

<section class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <?php // Ранее закрытую строку скрываем до первой отрисовки, чтобы она не мелькала ?>
    <?php if ($data['remember']): ?><script>try{if(localStorage.getItem('simflex:header-banner')==='<?= $key ?>'){document.currentScript.parentNode.hidden=true}}catch(e){}</script><?php endif; ?>
    <div class="header-timer__container">
        <p class="header-timer__text"><?= htmlspecialchars($data['text']) ?></p>
        <div class="header-timer__units" role="timer" aria-live="off"
            aria-label="<?= htmlspecialchars(sprintf($data['timeLabel'], $days, $hours, $minutes)) ?>">
            <?php foreach ([$days, $hours, $minutes, $seconds] as $i => $value): ?>
                <span class="header-timer__unit" aria-hidden="true" data-timer-unit="<?= $i ?>">
                    <span class="header-timer__value"><?= $pad($value) ?></span>
                    <span class="header-timer__caption"><?= htmlspecialchars($data['units'][$i]) ?></span>
                </span>
            <?php endforeach; ?>
        </div>
        <div class="header-timer__buttons">
            <?php if ($hasButton): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'header-timer__button',
                    text: htmlspecialchars($data['buttonText']),
                    link: $data['buttonLink'],
                    style: $data['buttonStyle'],
                    size: UIButtonsMainSize::Small,
                    theme: $data['closeTheme']
                ) ?>
            <?php endif; ?>
            <?= Button::drawUIButtonsMain(
                className: 'header-timer__close',
                iconLeft: 'close',
                style: UIButtonsMainStyle::Flat,
                size: UIButtonsMainSize::Small,
                theme: $data['closeTheme'],
                attributes: ['type' => 'button', 'aria-label' => $data['closeLabel'], 'data-header-banner-close' => '']
            ) ?>
        </div>
    </div>
</section>
