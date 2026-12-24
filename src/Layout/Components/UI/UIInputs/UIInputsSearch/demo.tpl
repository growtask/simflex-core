<?php

/**
 * Демо UIInputsSearch: размеры × стили, подпись, значение, отключённое поле (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsSearch\Layout as SearchInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainStyle;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$inputTheme = UIInputsMainTheme::from($theme);

$nextId = static function () use ($theme): string {
    static $n = [];
    $n[$theme] = ($n[$theme] ?? 0) + 1;

    return 'ui-search-' . $theme . '-' . $n[$theme];
};

?>
<?php foreach (UIInputsMainSize::cases() as $size): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $size->name ?></h3>
    <div class="ui-showcase__row">
        <?php foreach (UIInputsMainStyle::cases() as $style): ?>
            <?= SearchInput::drawUIInputsSearch(id: $nextId(), style: $style, size: $size, theme: $inputTheme) ?>
            <?= SearchInput::drawUIInputsSearch(id: $nextId(), value: 'Поиск', style: $style, size: $size, theme: $inputTheme) ?>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Подпись и состояния</h3>
<div class="ui-showcase__row">
    <?= SearchInput::drawUIInputsSearch(
        id: $nextId(),
        labelText: 'Подпись',
        labelPos: UIInputsMainLabelPos::Standard,
        theme: $inputTheme,
    ) ?>
    <?= SearchInput::drawUIInputsSearch(
        id: $nextId(),
        labelText: 'Подпись внутри',
        labelPos: UIInputsMainLabelPos::Inside,
        theme: $inputTheme,
    ) ?>
    <?= SearchInput::drawUIInputsSearch(id: $nextId(), value: 'Поиск', theme: $inputTheme, attributes: ['disabled' => 'disabled']) ?>
</div>
