<?php

/** @var array $data */

use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\Layout as Loader;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;

$classes = ['preloader', "preloader-theme_{$data['theme']}", $data['inline'] ? 'preloader_inline' : '', $data['className']];
$attributes = $data['attributes'] + ['aria-busy' => 'true'] + ($data['inline'] ? [] : ['data-sf-preloader' => (string)$data['minDuration']]);
?>
<div class="<?= htmlspecialchars(trim(implode(' ', array_filter($classes)))) ?>" <?= buildAttrs($attributes) ?>>
    <?= $data['logoHtml'] ?>
    <?= Loader::drawUILoadersMain(
        size: UILoadersMainSize::ExtraLarge,
        style: UILoadersMainStyle::Primary,
        theme: UILoadersMainTheme::from($data['theme']),
        label: $data['label'],
        className: 'preloader__loader',
    ) ?>
</div>
