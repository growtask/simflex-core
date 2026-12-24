<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitLayout;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitSize;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\BaseItemsBenefitTheme;
use Simflex\Core\Layout\Components\Base\BaseItems\BaseItemsBenefit\Layout as Benefit;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as Img;
use Simflex\Core\Layout\Components\Services\ServicesPrice\ServicesPriceMain\Layout as Price;
use Simflex\Core\Layout\Components\Services\ServicesPrice\ServicesPriceMain\ServicesPriceMainTheme;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainStyle;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\Layout as UIBadgesMain;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$esc = static fn($value): string => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$cover = $data['layout'] === 'cover';
// у cover текст на тёмной подложке: содержимое в тёмной теме
$inner = $cover ? 'dark' : $data['theme'];
$media = $data['media'] !== '' ? $data['media']
    : ($data['image'] !== '' ? Img::drawPartsPlaceholdersImg(src: $data['image'], alt: $data['imageAlt'], imgClass: 'hero__img',
        attributes: ['loading' => 'eager', 'fetchpriority' => 'high']) : '');
$benefits = '';
foreach ($data['benefits'] as $benefit) {
    $benefits .= Benefit::drawBaseItemsBenefit(
        title: (string)$benefit['title'],
        text: (string)($benefit['text'] ?? ''),
        icon: (string)($benefit['icon'] ?? 'check'),
        line: false,
        size: BaseItemsBenefitSize::Small,
        layout: BaseItemsBenefitLayout::Horizontal,
        theme: BaseItemsBenefitTheme::from($inner),
        headingLevel: 2,
    );
}
$classes = ['hero', "hero_layout_{$data['layout']}", "hero-theme_{$data['theme']}",
    $media === '' || $data['layout'] === 'center' ? 'hero_no-media' : '', $data['className']];
?>
<section class="<?= $esc(implode(' ', array_filter($classes))) ?>">
    <?php if ($cover && $media !== ''): ?>
        <div class="hero__cover" aria-hidden="true"><?= $media ?></div>
    <?php endif; ?>
    <div class="hero__content">
        <div class="hero__text">
            <?php if ($data['badges']): ?>
                <div class="hero__badges">
                    <?php foreach (array_values($data['badges']) as $i => $badge): ?>
                        <?= UIBadgesMain::drawUIBadgesMain(text: $esc($badge), style: $i === 0 ? UIBadgesMainStyle::PrimaryLight : UIBadgesMainStyle::Secondary) ?>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
            <h1 class="hero__title"><?= $esc($data['title']) ?></h1>
            <?php if ($data['description'] !== ''): ?>
                <p class="hero__description"><?= $esc($data['description']) ?></p>
            <?php endif; ?>
            <?php if ($benefits !== ''): ?>
                <ul class="hero__benefits"><?= $benefits ?></ul>
            <?php endif; ?>
        </div>
        <?php if ($data['price']): ?>
            <?= Price::drawServicesPriceMain(...$data['price'] + ['theme' => ServicesPriceMainTheme::from($inner), 'className' => 'hero__price']) ?>
        <?php endif; ?>
        <?php if ($data['portfolioText'] !== '' && $data['portfolioLink'] !== ''): ?>
            <?= Button::drawUIButtonsMain(className: 'hero__portfolio', text: $esc($data['portfolioText']), link: $data['portfolioLink'],
                style: UIButtonsMainStyle::Secondary, theme: UIButtonsMainTheme::from($inner)) ?>
        <?php endif; ?>
    </div>
    <?php if (!$cover && $media !== '' && $data['layout'] !== 'center'): ?>
        <div class="hero__media"><?= $media ?></div>
    <?php endif; ?>
</section>
