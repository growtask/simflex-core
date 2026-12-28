<?php

/**
 * Вход в админку (компонент макета login-card, состояния default, empty, wrong, last, locked): уведомление над
 * полями, подписи под пустыми полями, при блокировке поля и «Войти» недоступны; «Не помню пароль» — на месте
 * формы карточка восстановления (restore-card) с пояснением, к кому обратиться
 * @var \Simflex\Core\Admin\Page $page
 * @var string $back Адрес, на который вернуться после входа
 */

use Simflex\Core\Admin\Auth;
use Simflex\Core\Admin\Page;
use Simflex\Core\Extensions\Alert\Alert;
use Simflex\Core\Http\Csrf;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\Layout as Notice;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeStyle;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainLabelPos;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\Layout as Checkbox;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;

$theme = $page->getTheme();
$messages = Alert::drawAdminMessages($theme);
$state = Auth::takeFormState();
$errors = $state['errors'];
// неверная пара: красными оба поля, без подписей под ними — сообщение одно, в уведомлении
$isRejected = in_array($state['style'], ['error', 'alert'], true) && $state['login'] !== '' && !$state['isLocked'];
$invalidClass = $isRejected ? 'text-input_error' : '';
$invalidAttributes = $isRejected ? ['aria-invalid' => 'true'] : [];
$lockedAttributes = $state['isLocked'] ? ['disabled' => 'disabled'] : [];
$notice = static fn(string $title, string $text, string $style): string => Notice::drawUIFeedbackNotice(
    $title,
    $text,
    UIFeedbackNoticeStyle::from($style),
    UIFeedbackNoticeTheme::from($theme),
);
$action = Page::url('login') . '?r=' . urlencode($back);
// компоненты рисуются до head: их стили собирает $page->getMeta()
$card = $page->drawLogo('auth__logo', '/')
    . '<form class="auth-card auth-card-theme_' . $theme . '" method="post" novalidate action="'
    . htmlspecialchars($action) . '">'
    . '<input type="hidden" name="' . Csrf::FIELD . '" value="' . Csrf::token() . '">'
    . '<h1 class="auth-card__title">Вход в панель управления</h1>'
    . $messages['notices']
    . ($state['title'] !== '' ? $notice($state['title'], $state['text'], $state['style']) : '')
    . '<div class="auth-card__fields">'
    . TextInput::drawUIInputsMain(
        className: $invalidClass,
        placeholder: 'Логин',
        labelText: 'Логин',
        labelPos: UIInputsMainLabelPos::Standard,
        theme: UIInputsMainTheme::from($theme),
        icon: 'user',
        id: 'login-name',
        value: $state['login'],
        error: $errors['login'] ?? '',
        attributes: [
            'name' => 'login[login]',
            'autocomplete' => 'username',
            'autocapitalize' => 'off',
            'required' => 'required',
        ] + ($state['login'] === '' ? ['autofocus' => 'autofocus'] : []) + $invalidAttributes + $lockedAttributes,
    )
    . TextInput::drawUIInputsMain(
        className: $invalidClass,
        placeholder: 'Пароль',
        labelText: 'Пароль',
        labelPos: UIInputsMainLabelPos::Standard,
        theme: UIInputsMainTheme::from($theme),
        icon: 'lock-on',
        id: 'login-password',
        attributes: ['name' => 'login[password]', 'required' => 'required']
            + ($state['login'] !== '' ? ['autofocus' => 'autofocus'] : []) + $invalidAttributes + $lockedAttributes,
        kind: UIInputsMainKind::Password,
        error: $errors['password'] ?? '',
    )
    . '</div>'
    . Checkbox::drawUISwitchesCheckBox(
        text: 'Запомнить меня',
        theme: UISwitchesCheckBoxTheme::from($theme),
        attributes: ['name' => 'login[remember]', 'checked' => 'checked'] + $lockedAttributes,
    )
    . '<div class="auth-card__buttons">'
    . Button::drawUIButtonsMain(
        text: 'Войти',
        size: UIButtonsMainSize::Large,
        theme: UIButtonsMainTheme::from($theme),
        attributes: ['type' => 'submit'],
        disabled: $state['isLocked'],
        loader: true,
    )
    . Button::drawUIButtonsMain(
        className: 'auth-card__restore',
        text: 'Не помню пароль',
        style: UIButtonsMainStyle::Secondary,
        size: UIButtonsMainSize::Large,
        theme: UIButtonsMainTheme::from($theme),
    )
    . '</div>'
    . '</form>'
    . '<section class="auth-card auth-card_restore auth-card-theme_' . $theme . '" hidden>'
    . '<div class="auth-card__head">'
    . '<h1 class="auth-card__title">Восстановление доступа</h1>'
    . '<p class="auth-card__text">Напишите администратору сайта — он задаст новый пароль.</p>'
    . '</div>'
    . '<div class="auth-card__buttons">'
    . Button::drawUIButtonsMain(
        className: 'auth-card__back',
        text: 'Назад ко входу',
        size: UIButtonsMainSize::Large,
        theme: UIButtonsMainTheme::from($theme),
    )
    . '</div>'
    . '</section>'
    . '<p class="auth__version">Simflex CMS v' . htmlspecialchars(getSimflexVersion()) . '</p>';
?>
<!DOCTYPE html>
<html lang="ru" data-theme="<?= $theme ?>">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <link rel="stylesheet" href="<?= asset('fonts/inter.css') ?>"/>
        <?= $page->drawFavicon() ?>
        <title>Simflex Admin</title>
        <?= $page->getMeta() ?>
    </head>
    <body>
        <main class="auth"><?= $card ?></main>
        <script>
            // пустые поля — подпись под полем, без всплывающих подсказок браузера
            (() => {
                const form = document.querySelector('form.auth-card');
                const messages = <?= json_encode([
                    'login-name' => Auth::EMPTY_LOGIN_MESSAGE,
                    'login-password' => Auth::EMPTY_PASSWORD_MESSAGE,
                ], JSON_UNESCAPED_UNICODE | JSON_HEX_TAG) ?>;
                const mark = (input, message) => {
                    input.closest('.text-input').classList.toggle('text-input_error', message !== '');
                    input.toggleAttribute('aria-invalid', message !== '');
                    const error = document.getElementById(input.id + '-error');
                    error.textContent = message;
                    error.classList.toggle('hidden', message === '');
                };
                const submit = form.querySelector('[type=submit]');
                // пока ждём ответ сервера, «Войти» в загрузке и повторно форму не отправляет
                const setSending = (isSending) => {
                    submit.classList.toggle('loading', isSending);
                    submit.setAttribute('aria-busy', String(isSending));
                };
                // возврат кнопкой «Назад» достаёт страницу из памяти браузера вместе с загрузкой
                window.addEventListener('pageshow', () => setSending(false));
                form.addEventListener('submit', (event) => {
                    if (submit.classList.contains('loading')) {
                        event.preventDefault();
                        return;
                    }
                    const empty = Object.keys(messages).map((id) => document.getElementById(id)).filter((input) => {
                        const isEmpty = (input.type === 'password' ? input.value : input.value.trim()) === '';
                        mark(input, isEmpty ? messages[input.id] : '');
                        return isEmpty;
                    });
                    if (empty.length) {
                        event.preventDefault();
                        empty[0].focus();
                        return;
                    }
                    setSending(true);
                });
                form.addEventListener('input', (event) => {
                    if (messages[event.target.id]) {
                        mark(event.target, '');
                    }
                });
            })();

            // «Не помню пароль» и «Назад ко входу» меняют карточки местами
            (() => {
                const [form, restore] = document.querySelectorAll('.auth-card');
                const open = document.querySelector('.auth-card__restore');
                const back = document.querySelector('.auth-card__back');
                const toggle = (isRestore) => {
                    form.hidden = isRestore;
                    restore.hidden = !isRestore;
                    (isRestore ? back : open).focus();
                };
                open.addEventListener('click', () => toggle(true));
                back.addEventListener('click', () => toggle(false));
                document.addEventListener('keydown', (event) => {
                    if (event.key === 'Escape' && !restore.hidden) {
                        toggle(false);
                    }
                });
            })();
        </script>
    </body>
</html>
