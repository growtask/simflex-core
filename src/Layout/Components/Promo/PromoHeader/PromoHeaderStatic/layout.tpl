<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$classes = [
    'header-static',
    "header-static-theme_{$data['theme']}",
    $data['className'] ?? '',
];
$hasButton = $data['buttonText'] !== '' && $data['buttonLink'] !== '';
$key = htmlspecialchars($data['key']);
?>

<section class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" role="region"
    aria-label="<?= htmlspecialchars($data['label']) ?>" data-header-banner="<?= $key ?>"
    <?= $data['remember'] ? '' : 'data-remember="0"' ?> <?= buildAttrs($data['attributes'] ?? []) ?>>
    <?php // Ранее закрытую строку скрываем до первой отрисовки, чтобы она не мелькала ?>
    <?php if ($data['remember']): ?><script>try{if(localStorage.getItem('simflex:header-banner')==='<?= $key ?>'){document.currentScript.parentNode.hidden=true}}catch(e){}</script><?php endif; ?>
    <div class="header-static__container">
        <p class="header-static__text"><?= htmlspecialchars($data['text']) ?></p>
        <div class="header-static__buttons">
            <?php if ($hasButton): ?>
                <?= Button::drawUIButtonsMain(
                    className: 'header-static__button',
                    text: htmlspecialchars($data['buttonText']),
                    link: $data['buttonLink'],
                    style: $data['buttonStyle'],
                    size: UIButtonsMainSize::Small,
                    theme: $data['closeTheme']
                ) ?>
            <?php endif; ?>
            <?= Button::drawUIButtonsMain(
                className: 'header-static__close',
                iconLeft: 'close',
                style: UIButtonsMainStyle::Flat,
                size: UIButtonsMainSize::Small,
                theme: $data['closeTheme'],
                attributes: ['type' => 'button', 'aria-label' => $data['closeLabel'], 'data-header-banner-close' => '']
            ) ?>
        </div>
    </div>
</section>
