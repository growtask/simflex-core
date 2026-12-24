<?php

/**
 * Вход в админку (компонент макета login-card): логин и пароль с иконками, «Запомнить меня», ошибка входа
 * уведомлением над полями, «Не помню пароль» — форма восстановления growtask.ru в iframe
 * @var \Simflex\Core\Admin\Page $page
 * @var string $back Адрес, на который вернуться после входа
 */

use Simflex\Core\Admin\Page;
use Simflex\Core\Extensions\Alert\Alert;
use Simflex\Core\Http\Csrf;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\Layout as Checkbox;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\System\Container;

$theme = $page->getTheme();
$messages = Alert::drawAdminMessages($theme);
$errorAttributes = $messages['notices'] !== '' ? ['aria-invalid' => 'true'] : [];
$action = Page::url('login') . '?r=' . urlencode($back);
// компоненты рисуются до head: их стили собирает $page->getMeta()
$card = $page->drawLogo('auth__logo', '/')
    . '<form class="auth-card auth-card-theme_' . $theme . '" method="post" action="'
    . htmlspecialchars($action) . '">'
    . '<input type="hidden" name="' . Csrf::FIELD . '" value="' . Csrf::token() . '">'
    . '<h1 class="auth-card__title">Вход в панель управления</h1>'
    . $messages['notices']
    . '<div class="auth-card__fields">'
    . TextInput::drawUIInputsMain(
        placeholder: 'Логин',
        labelText: 'Логин',
        theme: UIInputsMainTheme::from($theme),
        icon: 'user',
        attributes: [
            'name' => 'login[login]',
            'autocomplete' => 'username',
            'autocapitalize' => 'off',
            'required' => 'required',
            'autofocus' => 'autofocus',
        ] + $errorAttributes,
    )
    . TextInput::drawUIInputsMain(
        placeholder: 'Пароль',
        labelText: 'Пароль',
        theme: UIInputsMainTheme::from($theme),
        icon: 'lock-on',
        attributes: ['name' => 'login[password]', 'required' => 'required'] + $errorAttributes,
        kind: UIInputsMainKind::Password,
    )
    . '</div>'
    . Checkbox::drawUISwitchesCheckBox(
        text: 'Запомнить меня',
        theme: UISwitchesCheckBoxTheme::from($theme),
        attributes: ['name' => 'login[remember]', 'checked' => 'checked'],
    )
    . '<div class="auth-card__buttons">'
    . Button::drawUIButtonsMain(
        text: 'Войти',
        theme: UIButtonsMainTheme::from($theme),
        attributes: ['type' => 'submit'],
    )
    . Button::drawUIButtonsMain(
        className: 'auth-card__restore',
        text: 'Не помню пароль',
        style: UIButtonsMainStyle::Secondary,
        theme: UIButtonsMainTheme::from($theme),
    )
    . '</div>'
    . '<p class="auth-card__text" id="login-restore-sent" role="status" hidden>Заявка успешно отправлена</p>'
    . '</form>'
    . '<p class="auth__version">Simflex CMS v' . htmlspecialchars(getSimflexVersion()) . '</p>';
$restoreUrl = 'https://growtask.ru/remoteform.php?tpl=pass&ws=https://' . Container::getRequest()->getHost();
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
        <iframe class="auth__restore-frame" id="iframe-login" title="Восстановление пароля"
                src="<?= htmlspecialchars($restoreUrl) ?>" hidden></iframe>
        <script>
            // восстановление пароля: форма growtask.ru поверх страницы, ответ — postMessage close-iframe / success
            (() => {
                const frame = document.getElementById('iframe-login');
                document.querySelector('.auth-card__restore').addEventListener('click', () => {
                    frame.hidden = false;
                });
                window.addEventListener('message', (event) => {
                    if (event.data === 'close-iframe' || event.data === 'success') {
                        frame.hidden = true;
                    }
                    if (event.data === 'success') {
                        document.getElementById('login-restore-sent').hidden = false;
                    }
                });
            })();
        </script>
    </body>
</html>
