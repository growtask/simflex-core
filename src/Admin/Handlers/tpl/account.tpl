<?php

/**
 * Профиль текущего пользователя (Handlers\Account): роль и логин, имя, email, новый пароль; выход
 * @var array{role_name: string, login: string, name: string, email: string} $data
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Http\Csrf;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$theme = Page::get()->getTheme();
$input = fn(string $label, string $name, string $value, array $attributes = [], UIInputsMainKind $kind = UIInputsMainKind::Text)
    => '<div class="form-input">' . TextInput::drawUIInputsMain(
        placeholder: $label,
        labelText: $label,
        labelPos: UIInputsMainLabelPos::Standard,
        theme: UIInputsMainTheme::from($theme),
        id: 'account-' . $name,
        attributes: $attributes + ($name !== '' ? ['name' => $name] : []),
        kind: $kind,
        value: $value,
        reset: false,
    ) . '</div>';
$save = Button::drawUIButtonsMain(
    text: 'Сохранить',
    size: UIButtonsMainSize::Small,
    theme: UIButtonsMainTheme::from($theme),
    attributes: ['type' => 'submit'],
    loader: true,
    iconLeft: 'check',
);
?>
<form class="edit-form edit-form-theme_<?= $theme ?>" action="" method="post" data-sf="edit-form">
    <input type="hidden" name="<?= Csrf::FIELD ?>" value="<?= Csrf::token() ?>"/>
    <?= Page::get()->drawPageHead('Данные пользователя', $save) ?>
    <div class="edit-layout">
        <div class="edit-main">
            <section class="form-section form-section_open" data-sf-form-section>
                <h2 class="form-section__title">
                    <button type="button" class="form-section__head" aria-expanded="true" aria-controls="account-main">
                        <span class="form-section__name">Учётная запись</span>
                        <?= renderIcon('chevron-m-down', 'form-section__chevron') ?>
                    </button>
                </h2>
                <div class="form-section__body" id="account-main">
                    <div class="form-section__grid">
                        <?= $input('Роль', '', (string)$data['role_name'], ['disabled' => 'disabled']) ?>
                        <?= $input('Логин', '', (string)$data['login'], ['disabled' => 'disabled']) ?>
                        <?= $input('Имя', 'name', (string)$data['name']) ?>
                        <?= $input('E-mail', 'email', (string)$data['email'], kind: UIInputsMainKind::Email) ?>
                        <?= $input('Новый пароль', 'password', '', [
                            'autocomplete' => 'new-password',
                            'placeholder' => 'Оставьте пустым, если не требуется изменить',
                        ], UIInputsMainKind::Password) ?>
                    </div>
                </div>
            </section>
        </div>
    </div>
    <div class="edit-bar edit-bar-theme_<?= $theme ?>" role="toolbar" aria-label="Сохранение">
        <?= $save ?>
        <?= Button::drawUIButtonsMain(
            text: 'Выйти из админки',
            link: Page::url('logout'),
            style: UIButtonsMainStyle::Outline,
            size: UIButtonsMainSize::Small,
            theme: UIButtonsMainTheme::from($theme),
            iconLeft: 'log-out',
        ) ?>
    </div>
</form>
