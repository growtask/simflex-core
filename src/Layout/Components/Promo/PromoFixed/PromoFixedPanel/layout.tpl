<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Promo\PromoFixed\PromoFixedCta\Layout as PromoFixedCta;
use Simflex\Core\Layout\Components\UI\Badge\BadgeSize;
use Simflex\Core\Layout\Components\UI\Badge\BadgeStyle;
use Simflex\Core\Layout\Components\UI\Badge\Layout as Badge;
use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\ButtonIconSmallTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainSize;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainStyle;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\ButtonMainTheme;
use Simflex\Core\Layout\Components\UI\Button\ButtonMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\Loader\LoaderSkeleton\Layout as Skeleton;
use Simflex\Core\Layout\Components\UI\Loader\LoaderSkeleton\LoaderSkeletonShape;
use Simflex\Core\Layout\Components\UI\Loader\LoaderSkeleton\LoaderSkeletonSize;
use Simflex\Core\Layout\Components\UI\Loader\LoaderSkeleton\LoaderSkeletonTheme;
use Simflex\Core\Layout\Components\UI\Marker\Layout as Marker;
use Simflex\Core\Layout\Components\UI\Marker\MarkerSize;
use Simflex\Core\Layout\Components\UI\Marker\MarkerStyle;
use Simflex\Core\Layout\Components\UI\Marker\MarkerTheme;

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
$iconTheme = $dark ? ButtonIconSmallTheme::Dark : ButtonIconSmallTheme::Light;
$buttonTheme = $dark ? ButtonMainTheme::Dark : ButtonMainTheme::Light;
$markerTheme = $dark ? MarkerTheme::Dark : MarkerTheme::Light;
$skeletonTheme = $dark ? LoaderSkeletonTheme::Dark : LoaderSkeletonTheme::Light;
// Лента, фильтры и действия есть и у закрытой панели: открывает её скрипт
$full = in_array($state, ['closed', 'open'], true);
$showTools = $full || $state === 'empty';
?>
<div class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="fixed-panel__button" <?= $isOpen ? 'hidden' : '' ?>>
        <button type="button" class="fixed-panel__trigger" aria-label="<?= $esc($data['openLabel']) ?>" aria-expanded="false" data-fixed-panel-open>
            <?= renderIcon('megaphone', 'fixed-panel__trigger-icon') ?>
        </button>
        <?= Badge::drawBadge(
            className: 'fixed-panel__counter',
            text: (string)$data['counter'],
            style: BadgeStyle::Error,
            size: BadgeSize::ExtraSmall,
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
            <?= ButtonIcon::drawButtonIconSmall(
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
                <?= Marker::drawMarker(className: 'fixed-panel__marker', icon: 'megaphone', size: MarkerSize::Large, style: MarkerStyle::Error, theme: $markerTheme) ?>
                <div class="fixed-panel__state-text">
                    <p class="fixed-panel__state-title"><?= $esc($data['emptyTitle']) ?></p>
                    <p class="fixed-panel__state-desc"><?= $esc($data['emptyText']) ?></p>
                </div>
            </div>
        <?php endif; ?>

        <?php if ($state === 'loading'): ?>
            <div class="fixed-panel__skeleton">
                <?= Skeleton::drawLoaderSkeleton(shape: LoaderSkeletonShape::Rect, size: LoaderSkeletonSize::Large, theme: $skeletonTheme, width: '100%', className: 'fixed-panel__skeleton-card') ?>
                <?= Skeleton::drawLoaderSkeleton(theme: $skeletonTheme, width: '100%') ?>
                <?= Skeleton::drawLoaderSkeleton(theme: $skeletonTheme, width: '55%') ?>
                <?= Skeleton::drawLoaderSkeleton(shape: LoaderSkeletonShape::Rect, size: LoaderSkeletonSize::Large, theme: $skeletonTheme, width: '100%', className: 'fixed-panel__skeleton-card') ?>
                <?= Skeleton::drawLoaderSkeleton(theme: $skeletonTheme, width: '100%') ?>
                <?= Skeleton::drawLoaderSkeleton(theme: $skeletonTheme, width: '55%') ?>
            </div>
        <?php endif; ?>

        <?php if ($state === 'error'): ?>
            <div class="fixed-panel__state" role="alert">
                <?= Marker::drawMarker(className: 'fixed-panel__marker', size: MarkerSize::Large, style: MarkerStyle::Error, theme: $markerTheme) ?>
                <div class="fixed-panel__state-text">
                    <p class="fixed-panel__state-title"><?= $esc($data['errorTitle']) ?></p>
                    <p class="fixed-panel__state-desc"><?= $esc($data['errorText']) ?></p>
                </div>
                <?= Button::drawButtonMain(
                    className: 'fixed-panel__retry',
                    text: $esc($data['retryText']),
                    style: ButtonMainStyle::Primary,
                    size: ButtonMainSize::Medium,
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
