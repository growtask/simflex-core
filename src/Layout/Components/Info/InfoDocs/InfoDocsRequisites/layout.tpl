<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\ButtonIconSmallTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\Other\Separator\Layout as Separator;
use Simflex\Core\Layout\Components\UI\Other\Separator\SeparatorTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$classes = ['info-requisites', "info-requisites-theme_{$data['theme']}", $data['className']];
?>

<ul class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php foreach ($data['rows'] as $index => $row): ?>
        <li class="info-requisites__item">
            <?php if ($index > 0): ?>
                <?= Separator::drawSeparator(theme: SeparatorTheme::from($data['theme'])) ?>
            <?php endif; ?>
            <div class="info-requisites__row">
                <span class="info-requisites__label"><?= $esc($row['label']) ?></span>
                <span class="info-requisites__data">
                    <span class="info-requisites__value"><?= $esc($row['value']) ?></span>
                    <?php if ($data['copy']): ?>
                        <?= ButtonIcon::drawButtonIconSmall(
                            icon: 'copy',
                            label: 'Скопировать: ' . $row['label'],
                            className: 'info-requisites__copy',
                            theme: ButtonIconSmallTheme::from($data['theme']),
                            attributes: ['data-info-copy' => trim((string)$row['value'])]
                        ) ?>
                    <?php endif; ?>
                </span>
            </div>
        </li>
    <?php endforeach; ?>
    <?php if ($data['copy']): ?>
        <li class="info-requisites__status" role="status"></li>
    <?php endif; ?>
</ul>
