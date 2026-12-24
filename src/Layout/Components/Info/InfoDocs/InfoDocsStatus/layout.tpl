<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Parts\PartsStates\Layout as PartsStates;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesStyle;
use Simflex\Core\Layout\Components\Parts\PartsStates\PartsStatesTheme;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainStyle;

$error = $data['style'] === 'error';
?>

<?= PartsStates::drawPartsStates(
    style: $error ? PartsStatesStyle::Error : PartsStatesStyle::Empty,
    theme: PartsStatesTheme::from($data['theme']),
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
    markerStyle: $error ? null : UIMarkerMainStyle::Gray
) ?>
