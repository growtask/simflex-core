<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\Layout as StepIndicator;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepSize;
use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderStep\BaseSliderStepTheme;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg\Layout as PartsPlaceholdersImg;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$slides = $data['slides'];
$total = count($slides);
$multiple = $total > 1;
$h = 'h' . (int)$data['headingLevel'];
$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$buttonTheme = $data['theme'] === 'dark' ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light;

$classes = ['page-main', "page-main-theme_{$data['theme']}", $multiple ? 'page-main_multiple' : '', $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + [
    'role' => 'region',
    'aria-roledescription' => 'carousel',
    'aria-label' => $data['label'],
];
if ($multiple) {
    $attrs += [
        'data-page-main' => '',
        'data-autoplay' => $data['autoplay'] ? '1' : '0',
        'data-interval' => (string)(int)$data['interval'],
    ];
}
$button = static fn(string $class, array $slide, string $textKey, string $linkKey): string => (($slide[$textKey] ?? '') !== '' && ($slide[$linkKey] ?? '') !== '')
    ? Button::drawUIButtonsMain(
        className: $class,
        text: htmlspecialchars((string)$slide[$textKey]),
        link: (string)$slide[$linkKey],
        style: UIButtonsMainStyle::Primary,
        size: UIButtonsMainSize::Medium,
        theme: UIButtonsMainTheme::Light,
        iconRight: 'arrow-up-right'
    )
    : '';
?>

<section class="<?= $esc(implode(' ', array_filter($classes))) ?>" <?= buildAttrs($attrs) ?>>
    <div class="page-main__viewport">
        <div class="page-main__track" <?= $multiple ? 'data-page-main-track' : '' ?>>
            <?php foreach ($slides as $i => $slide): ?>
                <?php
                $slideAttrs = [
                    'role' => 'group',
                    'aria-roledescription' => 'slide',
                ];
                if ($multiple) {
                    $slideAttrs['aria-label'] = sprintf($data['slideLabel'], $i + 1, $total);
                }
                // Неактивные слайды скрыты от скринридеров и выпадают из порядка фокуса
                if ($i > 0) {
                    $slideAttrs['aria-hidden'] = 'true';
                    $slideAttrs['inert'] = '';
                }
                ?>
                <div class="page-main__slide" <?= buildAttrs($slideAttrs) ?>>
                    <?php if (($slide['image'] ?? '') !== ''): ?>
                        <?= PartsPlaceholdersImg::drawPartsPlaceholdersImg(
                            src: $slide['image'],
                            alt: $slide['alt'] ?? '',
                            imgClass: 'page-main__img',
                            attributes: ['loading' => $i === 0 ? 'eager' : 'lazy', 'draggable' => 'false']
                        ) ?>
                    <?php endif; ?>
                    <div class="page-main__content">
                        <?php if (($slide['title'] ?? '') !== '' || ($slide['text'] ?? '') !== ''): ?>
                            <div class="page-main__heading">
                                <?php if (($slide['title'] ?? '') !== ''): ?>
                                    <<?= $h ?> class="page-main__title"><?= $esc($slide['title']) ?></<?= $h ?>>
                                <?php endif; ?>
                                <?php if (($slide['text'] ?? '') !== ''): ?>
                                    <p class="page-main__text"><?= $esc($slide['text']) ?></p>
                                <?php endif; ?>
                            </div>
                        <?php endif; ?>
                        <?= $data['centerButton'] ? $button('page-main__button', $slide, 'buttonText', 'buttonLink') : '' ?>
                    </div>
                    <?= $button('page-main__left', $slide, 'leftText', 'leftLink') ?>
                </div>
            <?php endforeach; ?>
        </div>

        <?php if ($multiple && $data['arrows']): ?>
            <div class="page-main__arrows">
                <?= Button::drawUIButtonsMain(
                    className: 'page-main__arrow page-main__arrow_prev',
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Medium,
                    theme: $buttonTheme,
                    iconLeft: 'arrow-left',
                    disabled: true,
                    attributes: ['aria-label' => $data['prevLabel'], 'data-page-main-prev' => '']
                ) ?>
                <?= Button::drawUIButtonsMain(
                    className: 'page-main__arrow page-main__arrow_next',
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Medium,
                    theme: $buttonTheme,
                    iconLeft: 'arrow-right',
                    attributes: ['aria-label' => $data['nextLabel'], 'data-page-main-next' => '']
                ) ?>
            </div>
        <?php endif; ?>
    </div>

    <?php if ($multiple && $data['steps']): ?>
        <?= StepIndicator::drawBaseSliderStep(
            className: 'page-main__steps',
            count: $total,
            active: 0,
            label: $data['label'],
            size: BaseSliderStepSize::Medium,
            theme: $data['theme'] === 'dark' ? BaseSliderStepTheme::Dark : BaseSliderStepTheme::Light,
            attributes: ['data-page-main-steps' => '']
        ) ?>
    <?php endif; ?>
</section>
