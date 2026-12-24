<?php

/** @var array $data */

use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavPagination\Layout as Pagination;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainSize;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$theme = $data['theme'];
$page = $data['page'];
$pageCount = $data['pageCount'];
$arrow = fn(int $to, string $icon, string $label, bool $disabled) => Button::drawUIButtonsMain(
    link: $disabled ? '' : Pagination::getUrl($data['urlPattern'], $to, $data['urlPageOffset']),
    icon: $icon,
    style: UIButtonsMainStyle::Flat,
    size: UIButtonsMainSize::Small,
    theme: UIButtonsMainTheme::from($theme),
    attributes: ['aria-label' => $label],
    disabled: $disabled,
);
?>
<nav class="pagination pagination_type_<?= $data['type'] ?> pagination-theme_<?= $theme ?> <?= htmlspecialchars($data['className']) ?>"
     aria-label="<?= htmlspecialchars($data['label']) ?>">
    <?php if ($data['type'] === 'more'): ?>
        <div class="pagination__more">
            <?= Button::drawUIButtonsMain(
                text: $data['moreText'],
                link: $page >= $pageCount ? '' : Pagination::getUrl($data['urlPattern'], $page + 1, $data['urlPageOffset']),
                style: UIButtonsMainStyle::Secondary,
                size: UIButtonsMainSize::Small,
                theme: UIButtonsMainTheme::from($theme),
                attributes: ['data-sf-pagination-more' => ''],
                disabled: $page >= $pageCount,
            ) ?>
            <?php if ($data['caption'] !== ''): ?>
                <span class="pagination__caption" aria-live="polite"><?= htmlspecialchars($data['caption']) ?></span>
            <?php endif; ?>
        </div>
    <?php else: ?>
    <div class="pagination__pages">
        <?= $arrow($page - 1, 'chevron-s-left', 'Предыдущая страница', $page <= 1) ?>
        <?php if ($data['type'] === 'compact'): ?>
            <span class="pagination__compact"><?= $page ?> / <?= $pageCount ?></span>
        <?php else: ?>
            <ol class="pagination__list">
                <?php foreach ($data['pages'] as $number): ?>
                    <?php if ($number === Pagination::GAP): ?>
                        <li class="pagination__gap pagination__item_desktop" aria-hidden="true">…</li>
                    <?php else: ?>
                        <li class="pagination__item<?= in_array($number, $data['mobilePages'], true) ? '' : ' pagination__item_desktop' ?>">
                            <?= Tab::drawUITabsMain(
                                text: (string)$number,
                                link: Pagination::getUrl($data['urlPattern'], $number, $data['urlPageOffset']),
                                style: UITabsMainStyle::Soft,
                                size: UITabsMainSize::Small,
                                theme: UITabsMainTheme::from($theme),
                                attributes: ['aria-label' => 'Страница ' . $number],
                                active: $number === $page,
                            ) ?>
                        </li>
                    <?php endif; ?>
                <?php endforeach; ?>
            </ol>
        <?php endif; ?>
        <?= $arrow($page + 1, 'chevron-s-right', 'Следующая страница', $page >= $pageCount) ?>
    </div>
    <?php if ($data['search'] && $pageCount > 1): ?>
        <form class="pagination__search" data-sf-pagination-search
              data-url-pattern="<?= htmlspecialchars($data['urlPattern']) ?>" data-page-count="<?= $pageCount ?>"
              data-page-offset="<?= (int)$data['urlPageOffset'] ?>">
            <?= TextInput::drawUIInputsMain(
                className: 'pagination__input',
                placeholder: 'Стр.',
                size: UIInputsMainSize::Small,
                theme: UIInputsMainTheme::from($theme),
                reset: false,
                attributes: [
                    'inputmode' => 'numeric',
                    'aria-label' => 'Номер страницы, от 1 до ' . $pageCount,
                    'name' => 'page',
                ],
            ) ?>
            <?= Button::drawUIButtonsMain(
                text: 'Перейти',
                style: UIButtonsMainStyle::Gray,
                size: UIButtonsMainSize::Small,
                theme: UIButtonsMainTheme::from($theme),
                attributes: ['type' => 'submit'],
            ) ?>
        </form>
    <?php endif; ?>
    <?php endif; ?>
</nav>
