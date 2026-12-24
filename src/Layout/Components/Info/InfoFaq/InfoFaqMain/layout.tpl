<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\UIAccordionMainSize;
use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\UIAccordionMainTheme;
use Simflex\Core\Layout\Components\UI\UIAccordion\UIAccordionMain\Layout as UIAccordionMain;
use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UISeparator\UISeparatorTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$h = 'h' . (int)$data['headingLevel'];
$classes = ['info-faq', "info-faq-theme_{$data['theme']}", $data['className']];
?>

<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($data['attributes']) ?>>
    <?php foreach ($data['chapters'] as $index => $chapter): ?>
        <?php if ($index > 0): ?>
            <?= UISeparator::drawUISeparator(className: 'info-faq__line', theme: UISeparatorTheme::from($data['theme'])) ?>
        <?php endif; ?>
        <section class="info-faq__chapter">
            <?php if ($chapter['title'] !== ''): ?>
                <<?= $h ?> class="info-faq__title"><?= $esc($chapter['title']) ?></<?= $h ?>>
            <?php endif; ?>
            <div class="info-faq__list">
                <?php foreach ($chapter['columns'] as $column): ?>
                    <ul class="info-faq__column">
                        <?php foreach ($column as $item): ?>
                            <?= UIAccordionMain::drawUIAccordionMain(
                                title: $esc($item['title']),
                                description: (string)($item['text'] ?? ''),
                                size: UIAccordionMainSize::Medium,
                                theme: UIAccordionMainTheme::from($data['theme']),
                                multipleOpen: true
                            ) ?>
                        <?php endforeach; ?>
                    </ul>
                <?php endforeach; ?>
            </div>
        </section>
    <?php endforeach; ?>
</div>
