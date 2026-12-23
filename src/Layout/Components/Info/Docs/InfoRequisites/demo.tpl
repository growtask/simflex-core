<?php

/**
 * Демо InfoRequisites (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\Docs\InfoRequisites\InfoRequisitesTheme;
use Simflex\Core\Layout\Components\Info\Docs\InfoRequisites\Layout as InfoRequisites;

$rows = [];
foreach ([
    'Компания' => 'ООО «Название»', 'ИНН / КПП' => '[ИНН] / [КПП]', 'ОГРН' => '[ОГРН]', 'Юр. адрес' => '[Адрес]',
    'Банк' => '[Название банка]', 'Счёт' => '[Номер счёта]', 'БИК' => '[БИК]', 'Почта' => '[Почта]', 'Телефон' => '[Телефон]',
] as $label => $value) {
    $rows[] = compact('label', 'value');
}
?>
<div style="max-width: 700px">
    <?= InfoRequisites::drawInfoRequisites($rows, theme: InfoRequisitesTheme::from($theme)) ?>
</div>
