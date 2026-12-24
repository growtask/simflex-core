<?php

/**
 * Демо Calendar: режимы дата, дата и время, время; с карточкой и без, с ограничением дат
 * (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainFormat;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainMode;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainSelection;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\UICalendarMainTheme;
use Simflex\Core\Layout\Components\UI\UICalendar\UICalendarMain\Layout as Calendar;

$calendarTheme = UICalendarMainTheme::from($theme);
$values = [
    UICalendarMainMode::Date->value => '2026-11-19',
    UICalendarMainMode::DateTime->value => '2026-11-19 14:30',
    UICalendarMainMode::Time->value => '14:30',
];

?>
<?php foreach (UICalendarMainMode::cases() as $mode): ?>
    <h3 class="ui-showcase__subtitle ui-m"><?= $mode->name ?></h3>
    <div class="ui-showcase__row">
        <?= Calendar::drawUICalendarMain(
            value: $values[$mode->value],
            mode: $mode,
            theme: $calendarTheme,
            id: 'ui-calendar-' . $mode->value . '-' . $theme,
        ) ?>
        <?= Calendar::drawUICalendarMain(
            mode: $mode,
            theme: $calendarTheme,
            card: false,
            id: 'ui-calendar-empty-' . $mode->value . '-' . $theme,
        ) ?>
    </div>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Выбор дней (UICalendarMainSelection)</h3>
<div class="ui-showcase__row">
    <?php foreach (UICalendarMainSelection::cases() as $selection): ?>
        <?= Calendar::drawUICalendarMain(
            value: $selection === UICalendarMainSelection::Range ? '2026-11-17/2026-11-21' : '2026-11-19',
            theme: $calendarTheme,
            selection: $selection,
            label: 'Календарь: ' . $selection->name,
            id: 'ui-calendar-selection-' . $selection->value . '-' . $theme,
        ) ?>
    <?php endforeach; ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Формат времени (UICalendarMainFormat)</h3>
<div class="ui-showcase__row">
    <?php foreach (UICalendarMainFormat::cases() as $format): ?>
        <?= Calendar::drawUICalendarMain(
            value: '14:30',
            mode: UICalendarMainMode::Time,
            theme: $calendarTheme,
            format: $format,
            id: 'ui-calendar-format-' . $format->value . '-' . $theme,
        ) ?>
    <?php endforeach; ?>
    <?= Calendar::drawUICalendarMain(
        value: '2026-11-19 14:30',
        mode: UICalendarMainMode::DateTime,
        theme: $calendarTheme,
        format: UICalendarMainFormat::H12,
        id: 'ui-calendar-datetime-12h-' . $theme,
    ) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Ограничение дат и шаг минут</h3>
<div class="ui-showcase__row">
    <?= Calendar::drawUICalendarMain(
        value: '2026-11-19',
        theme: $calendarTheme,
        min: '2026-11-10',
        max: '2026-11-25',
        id: 'ui-calendar-limit-' . $theme,
    ) ?>
    <?= Calendar::drawUICalendarMain(
        value: '14:30',
        mode: UICalendarMainMode::Time,
        theme: $calendarTheme,
        minuteStep: 15,
        id: 'ui-calendar-step-' . $theme,
    ) ?>
</div>
