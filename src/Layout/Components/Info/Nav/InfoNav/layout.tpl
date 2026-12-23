<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\Other\Separator\Layout as Separator;
use Simflex\Core\Layout\Components\UI\Other\Separator\SeparatorTheme;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainSize;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainStyle;
use Simflex\Core\Layout\Components\UI\Tab\TabMain\TabMainTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$groups = ['pages' => $data['pages'], 'links' => $data['links']];
$classes = ['info-nav', "info-nav-theme_{$data['theme']}", $data['className']];
$attributes = $data['attributes'] + ['aria-label' => $data['label']];
?>

<nav class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attributes) ?>>
    <?php foreach ($groups as $group => $items): ?>
        <?php if (!$items) { continue; } ?>
        <?php if ($group === 'links' && $data['pages'] && $data['line']): ?>
            <?= Separator::drawSeparator(className: 'info-nav__line', theme: SeparatorTheme::from($data['theme'])) ?>
        <?php endif; ?>
        <ul class="info-nav__list info-nav__list_<?= $group ?>">
            <?php foreach ($items as $item): ?>
                <li class="info-nav__item">
                    <?= Tab::drawTabMain(
                        className: 'info-nav__link',
                        text: $esc($item['text']),
                        link: (string)$item['href'],
                        iconRight: $group === 'links' ? 'chevron-m-right' : '',
                        style: TabMainStyle::Soft,
                        size: TabMainSize::Small,
                        theme: TabMainTheme::from($data['theme']),
                        active: !empty($item['active'])
                    ) ?>
                </li>
            <?php endforeach; ?>
        </ul>
    <?php endforeach; ?>
</nav>
