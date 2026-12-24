<?php

/**
 * Демо UILoadersOverlay: блок под вуалью и без неё (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersOverlay\Layout as UILoadersOverlay;

$loaderTheme = UILoadersMainTheme::from($theme);
$card = '<div style="padding:16px;width:280px;box-sizing:border-box;border-radius:var(--radius-ui-large);background:'
    . ($theme === 'dark' ? '#262626;color:#fff' : '#fff;color:#262626') . '">'
    . '<strong>Заголовок</strong><p style="margin:12px 0 0">Текст блока, который обновляется</p></div>';

?>
<div class="ui-showcase__row">
    <?= UILoadersOverlay::drawUILoadersOverlay($card, theme: $loaderTheme) ?>
    <?= UILoadersOverlay::drawUILoadersOverlay($card, active: false, theme: $loaderTheme) ?>
</div>
<h3 class="ui-showcase__subtitle ui-m">Включение и выключение (SfUi.loaderOverlay): вуаль проявляется, уходит быстрее</h3>
<div class="ui-showcase__row">
    <div id="ui-overlay-<?= $theme ?>"><?= UILoadersOverlay::drawUILoadersOverlay($card, active: false, theme: $loaderTheme) ?></div>
    <?= Button::drawUIButtonsMain(text: 'Переключить', style: UIButtonsMainStyle::Gray, size: UIButtonsMainSize::ExtraSmall, theme: UIButtonsMainTheme::from($theme), attributes: ['onclick' => 'var o=document.querySelector(\'#ui-overlay-' . $theme . ' .loader-overlay\'); SfUi.loaderOverlay(o, !o.classList.contains(\'loader-overlay_active\'))']) ?>
</div>
