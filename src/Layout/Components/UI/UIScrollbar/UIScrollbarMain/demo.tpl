<?php

/**
 * Демо Scrollbar: стиль × размер, со стрелками и без, вертикальная и горизонтальная (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\Layout as Scrollbar;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainDirection;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainSize;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainStyle;
use Simflex\Core\Layout\Components\UI\UIScrollbar\UIScrollbarMain\UIScrollbarMainTheme;

$scrollbarTheme = UIScrollbarMainTheme::from($theme);
$lines = '';
for ($i = 1; $i <= 24; $i++) {
    $lines .= '<p class="t3">Строка списка ' . $i . '</p>';
}
$wide = '<div style="display:flex;gap:16px;width:max-content">';
for ($i = 1; $i <= 14; $i++) {
    $wide .= '<span class="t3" style="white-space:nowrap">Элемент ' . $i . '</span>';
}
$wide .= '</div>';

?>
<?php foreach (UIScrollbarMainStyle::cases() as $style): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?>: вертикальная</h3>
    <div class="ui-showcase__row">
        <?php foreach (UIScrollbarMainSize::cases() as $size): ?>
            <?php foreach ([false, true] as $arrows): ?>
                <div class="ui-showcase__field">
                    <?= Scrollbar::drawUIScrollbarMain(
                        $lines,
                        $style,
                        UIScrollbarMainDirection::Vertical,
                        $size,
                        $arrows,
                        $scrollbarTheme,
                        height: '160px',
                        label: $style->name . ' ' . $size->name,
                    ) ?>
                </div>
            <?php endforeach; ?>
        <?php endforeach; ?>
    </div>

    <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?>: горизонтальная</h3>
    <?php foreach (UIScrollbarMainSize::cases() as $size): ?>
        <div class="ui-showcase__row">
            <?php foreach ([false, true] as $arrows): ?>
                <div class="ui-showcase__field">
                    <?= Scrollbar::drawUIScrollbarMain(
                        $wide,
                        $style,
                        UIScrollbarMainDirection::Horizontal,
                        $size,
                        $arrows,
                        $scrollbarTheme,
                        label: $style->name . ' ' . $size->name,
                    ) ?>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>
