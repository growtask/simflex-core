<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UISeparator\UISeparatorTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$groups = ['pages' => $data['pages'], 'links' => $data['links']];
$classes = ['info-nav', "info-nav-theme_{$data['theme']}", $data['className']];
$attributes = $data['attributes'] + ['aria-label' => $data['label']];
?>

<nav class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attributes) ?>>
    <?php foreach ($groups as $group => $items): ?>
        <?php if (!$items) { continue; } ?>
        <?php if ($group === 'links' && $data['pages'] && $data['line']): ?>
            <?= UISeparator::drawUISeparator(className: 'info-nav__line', theme: UISeparatorTheme::from($data['theme'])) ?>
        <?php endif; ?>
        <ul class="info-nav__list info-nav__list_<?= $group ?>">
            <?php foreach ($items as $item): ?>
                <li class="info-nav__item">
                    <?= Tab::drawUITabsMain(
                        className: 'info-nav__link',
                        text: $esc($item['text']),
                        link: (string)$item['href'],
                        iconRight: $group === 'links' ? 'chevron-m-right' : '',
                        style: UITabsMainStyle::Soft,
                        size: UITabsMainSize::Small,
                        theme: UITabsMainTheme::from($data['theme']),
                        active: !empty($item['active'])
                    ) ?>
                </li>
            <?php endforeach; ?>
        </ul>
    <?php endforeach; ?>
</nav>
