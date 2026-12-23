<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\States\Layout as States;
use Simflex\Core\Layout\Components\Parts\States\StatesStyle;
use Simflex\Core\Layout\Components\Parts\States\StatesTheme;
use Simflex\Core\Layout\Components\UI\Marker\MarkerStyle;

$error = $data['style'] === 'error';
?>

<?= States::drawStates(
    style: $error ? StatesStyle::Error : StatesStyle::Empty,
    theme: StatesTheme::from($data['theme']),
    title: $data['title'] !== '' ? $data['title'] : ($error ? 'Не удалось загрузить документы' : 'Документов пока нет'),
    text: $data['text'] !== '' ? $data['text'] : ($error ? 'Проверьте соединение и повторите' : 'Они появятся здесь позже'),
    buttons: $error,
    secondaryButton: false,
    primaryText: $data['retryText'],
    primaryLink: $data['retryLink'],
    primaryAttributes: ['data-info-retry' => ''],
    className: trim('info-status ' . $data['className']),
    attributes: $data['attributes'],
    icon: $error ? '' : 'file-search',
    markerStyle: $error ? null : MarkerStyle::Gray
) ?>
