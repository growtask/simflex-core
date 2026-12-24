<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;

$esc = static fn($value) => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$dark = $data['theme'] === 'dark';
$buttonTheme = $dark ? UIButtonsMainTheme::Dark : UIButtonsMainTheme::Light;
$classes = ['offer-push', "offer-push-state_{$data['state']}", "offer-push-theme_{$data['theme']}", $data['className'] ?? ''];
$attrs = ($data['attributes'] ?? []) + ['data-offer-push' => $data['state']];
if ($data['auto']) {
    $attrs['data-offer-push-auto'] = '';
}

// Содержимое карточки одного состояния: маркер, тексты, крестик и кнопки
$body = function (string $state) use ($data, $esc, $dark, $buttonTheme): string {
    $v = $data['variants'][$state];
    $actions = '';
    if ($v['primary'] !== '') {
        $actions .= Button::drawUIButtonsMain(
            className: 'offer-push__action',
            text: $esc($v['primary']),
            link: $state === 'blocked' ? $data['helpLink'] : '',
            style: UIButtonsMainStyle::Primary,
            size: UIButtonsMainSize::Small,
            theme: $buttonTheme,
            attributes: $state === 'default' ? ['data-offer-push-allow' => ''] : []
        );
    }
    if ($v['secondary'] !== '') {
        $actions .= Button::drawUIButtonsMain(
            className: 'offer-push__action',
            text: $esc($v['secondary']),
            link: $state === 'allowed' ? $data['settingsLink'] : '',
            style: UIButtonsMainStyle::Secondary,
            size: UIButtonsMainSize::Small,
            theme: $buttonTheme,
            attributes: $state === 'allowed' ? [] : ['data-offer-push-close' => '']
        );
    }
    $icon = $state === 'allowed' ? 'check' : 'megaphone';
    $close = ButtonIcon::drawUIButtonsIconSmall(
        icon: 'close',
        label: $data['closeLabel'],
        className: 'offer-push__close',
        theme: $dark ? UIButtonsIconSmallTheme::Dark : UIButtonsIconSmallTheme::Light,
        attributes: ['data-offer-push-close' => '']
    );

    return '<div class="offer-push__top">'
        . '<span class="offer-push__marker" aria-hidden="true">' . renderIcon($icon, 'offer-push__icon') . '</span>'
        . '<div class="offer-push__text"><p class="offer-push__title">' . $esc($v['title']) . '</p>'
        . '<p class="offer-push__desc">' . $esc($v['text']) . '</p></div>' . $close . '</div>'
        . '<div class="offer-push__actions">' . $actions . '</div>';
};
?>
<aside class="<?= $esc(implode(' ', array_filter($classes))) ?>" aria-label="<?= $esc($data['variants']['default']['title']) ?>" <?= buildAttrs($attrs) ?>>
    <div class="offer-push__body" data-offer-push-body role="status"><?= $body($data['state']) ?></div>
    <?php if ($data['auto']): ?>
        <?php foreach (['default', 'allowed', 'blocked'] as $state): ?>
            <template data-offer-push-state="<?= $state ?>"><?= $body($state) ?></template>
        <?php endforeach; ?>
    <?php endif; ?>
</aside>
