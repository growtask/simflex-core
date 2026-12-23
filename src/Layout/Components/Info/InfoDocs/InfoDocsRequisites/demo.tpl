<?php

/**
 * Демо InfoDocsRequisites (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsRequisites\InfoDocsRequisitesTheme;
use Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsRequisites\Layout as InfoDocsRequisites;

$rows = [];
foreach ([
    'Компания' => 'ООО «Название»', 'ИНН / КПП' => '[ИНН] / [КПП]', 'ОГРН' => '[ОГРН]', 'Юр. адрес' => '[Адрес]',
    'Банк' => '[Название банка]', 'Счёт' => '[Номер счёта]', 'БИК' => '[БИК]', 'Почта' => '[Почта]', 'Телефон' => '[Телефон]',
] as $label => $value) {
    $rows[] = compact('label', 'value');
}
?>
<div style="max-width: 700px">
    <?= InfoDocsRequisites::drawInfoDocsRequisites($rows, theme: InfoDocsRequisitesTheme::from($theme)) ?>
</div>
