<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\Layout as PromoFixedCta;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainSize;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainStyle;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\Layout as UIBadgesMain;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\Layout as Skeleton;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonShape;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersSkeleton\UILoadersSkeletonTheme;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\Layout as UIMarkerMain;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainSize;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainStyle;
use Simflex\Core\Layout\Components\UI\UIMarker\UIMarkerMain\UIMarkerMainTheme;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$state = $data['state'];
$dark = $data['theme'] === 'dark';
$isOpen = $state !== 'closed';
$classes = [
    'fixed-panel',
    "fixed-panel-theme_{$data['theme']}",
    "fixed-panel-state_{$state}",
    $data['inline'] ? 'fixed-panel_inline' : '',
    $isOpen ? 'fixed-panel_open' : '',
    $data['className'] ?? '',
];
$attrs = ($data['attributes'] ?? []) + ['data-fixed-panel' => ''];
$titleId = 'fixed-panel-title-' . substr(md5($data['title'] . $state . $data['theme']), 0, 6);
$iconTheme = $dark ? UIButtonsIconSmallTheme::Dark : UIButtonsIconSmallTheme::Light;
$buttonTheme = $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light;
$markerTheme = $dark ? UIMarkerMainTheme::Dark : UIMarkerMainTheme::Light;
$skeletonTheme = $dark ? UILoadersSkeletonTheme::Dark : UILoadersSkeletonTheme::Light;
// Лента, фильтры и действия есть и у закрытой панели: открывает её скрипт
$full = in_array($state, ['closed', 'open'], true);
$showTools = $full || $state === 'empty';
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="fixed-panel__button" <?= $isOpen ? 'hidden' : '' ?>>
        <button type="button" class="fixed-panel__trigger" aria-label="<?= $esc($data['openLabel']) ?>" aria-expanded="false" data-fixed-panel-open>
            <?= renderIcon('megaphone', 'fixed-panel__trigger-icon') ?>
        </button>
        <?= UIBadgesMain::drawUIBadgesMain(
            className: 'fixed-panel__counter',
            text: (string)$data['counter'],
            style: UIBadgesMainStyle::Error,
            size: UIBadgesMainSize::ExtraSmall,
            attributes: ($data['counter'] > 0 ? [] : ['hidden' => '']) + ['data-fixed-panel-counter' => '']
        ) ?>
    </div>

    <section class="fixed-panel__panel" role="dialog" aria-modal="false" aria-labelledby="<?= $esc($titleId) ?>"
        <?= $state === 'loading' ? 'aria-busy="true"' : '' ?> <?= $isOpen ? '' : 'hidden' ?> data-fixed-panel-panel>
        <div class="fixed-panel__head">
            <h2 class="fixed-panel__title" id="<?= $esc($titleId) ?>"><?= $esc($data['title']) ?></h2>
            <?php if ($full): ?>
                <button type="button" class="fixed-panel__read" data-fixed-panel-read><?= $esc($data['readAllText']) ?></button>
            <?php endif; ?>
            <?= ButtonIcon::drawUIButtonsIconSmall(
                icon: 'close',
                label: $data['closeLabel'],
                className: 'fixed-panel__close',
                theme: $iconTheme,
                attributes: ['data-fixed-panel-close' => '']
            ) ?>
        </div>

        <?php if ($showTools && $data['filters']): ?>
            <div class="fixed-panel__filters" role="group" aria-label="<?= $esc($data['title']) ?>">
                <?php foreach ($data['filters'] as $i => $filter): ?>
                    <button type="button" class="fixed-panel__chip<?= $i === 0 ? ' fixed-panel__chip_active' : '' ?>"
                        aria-pressed="<?= $i === 0 ? 'true' : 'false' ?>"
                        data-fixed-panel-filter="<?= $esc($filter['key'] ?? 'all') ?>"><?= $esc($filter['text']) ?></button>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

        <div class="fixed-panel__line"></div>

        <?php if ($full): ?>
            <div class="fixed-panel__scroll">
                <div class="fixed-panel__content" data-fixed-panel-content><?= $data['content'] ?></div>
                <div class="fixed-panel__mask" aria-hidden="true"></div>
            </div>
        <?php endif; ?>

        <?php if ($full || $state === 'empty'): ?>
            <?php // Показывается скриптом, когда все карточки закрыты или отфильтрованы; в состоянии empty видно сразу ?>
            <div class="fixed-panel__state" data-fixed-panel-empty <?= $full ? 'hidden' : '' ?>>
                <?= UIMarkerMain::drawUIMarkerMain(className: 'fixed-panel__marker', icon: 'megaphone', size: UIMarkerMainSize::Large, style: UIMarkerMainStyle::Error, theme: $markerTheme) ?>
                <div class="fixed-panel__state-text">
                    <p class="fixed-panel__state-title"><?= $esc($data['emptyTitle']) ?></p>
                    <p class="fixed-panel__state-desc"><?= $esc($data['emptyText']) ?></p>
                </div>
            </div>
        <?php endif; ?>

        <?php if ($state === 'loading'): ?>
            <div class="fixed-panel__skeleton">
                <?= Skeleton::drawUILoadersSkeleton(shape: UILoadersSkeletonShape::Rect, size: UILoadersSkeletonSize::Large, theme: $skeletonTheme, width: '100%', className: 'fixed-panel__skeleton-card') ?>
                <?= Skeleton::drawUILoadersSkeleton(theme: $skeletonTheme, width: '100%') ?>
                <?= Skeleton::drawUILoadersSkeleton(theme: $skeletonTheme, width: '55%') ?>
                <?= Skeleton::drawUILoadersSkeleton(shape: UILoadersSkeletonShape::Rect, size: UILoadersSkeletonSize::Large, theme: $skeletonTheme, width: '100%', className: 'fixed-panel__skeleton-card') ?>
                <?= Skeleton::drawUILoadersSkeleton(theme: $skeletonTheme, width: '100%') ?>
                <?= Skeleton::drawUILoadersSkeleton(theme: $skeletonTheme, width: '55%') ?>
            </div>
        <?php endif; ?>

        <?php if ($state === 'error'): ?>
            <div class="fixed-panel__state" role="alert">
                <?= UIMarkerMain::drawUIMarkerMain(className: 'fixed-panel__marker', size: UIMarkerMainSize::Large, style: UIMarkerMainStyle::Error, theme: $markerTheme) ?>
                <div class="fixed-panel__state-text">
                    <p class="fixed-panel__state-title"><?= $esc($data['errorTitle']) ?></p>
                    <p class="fixed-panel__state-desc"><?= $esc($data['errorText']) ?></p>
                </div>
                <?= Button::drawUIButtonsMain(
                    className: 'fixed-panel__retry',
                    text: $esc($data['retryText']),
                    style: UIButtonsMainStyle::Primary,
                    size: UIButtonsMainSize::Medium,
                    theme: $buttonTheme,
                    attributes: ['data-fixed-panel-retry' => '']
                ) ?>
            </div>
        <?php endif; ?>

        <?php if ($full && $data['ctas']): ?>
            <div class="fixed-panel__line"></div>
            <div class="fixed-panel__ctas">
                <?php foreach ($data['ctas'] as $cta): ?>
                    <?= PromoFixedCta::drawPromoFixedCta(
                        text: (string)$cta['text'],
                        link: (string)($cta['link'] ?? ''),
                        icon: (string)($cta['icon'] ?? 'scroll-text'),
                        theme: $data['ctaTheme'],
                        className: 'fixed-panel__cta',
                        attributes: (array)($cta['attributes'] ?? [])
                    ) ?>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </section>
</div>
