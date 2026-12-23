/**
 * Модуль подписки (.offer-subscribe[data-offer-subscribe]): проверяет e-mail и согласие, на отправке ставит state sending
 * и шлёт на модуль отменяемое событие `offer-subscribe:submit` (detail: { email, form }). Если код сайта отменил событие
 * (preventDefault), он отправляет данные сам и показывает итог через
 * `window.SfOfferSubscribe.setState(root, 'success' | 'default' | 'error', { email, error })`;
 * иначе форма уходит обычным POST. Без библиотек.
 */
(function () {
    if (window.SfOfferSubscribe) {
        return;
    }

    var EMAIL = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    function setState(root, state, options) {
        options = options || {};
        var form = root.querySelector('[data-offer-subscribe-form]');
        var formView = root.querySelector('[data-offer-subscribe-form-view]');
        var result = root.querySelector('[data-offer-subscribe-result]');
        var input = root.querySelector('input[name="email"]');
        var submit = root.querySelector('.offer-subscribe__submit');
        var field = root.querySelector('.offer-subscribe__email');
        var message = field ? field.querySelector('.text-input__error-message') : null;

        root.className = root.className.replace(/offer-subscribe-state_\w+/, 'offer-subscribe-state_' + state);
        root.dataset.state = state;
        if (formView) {
            formView.hidden = state === 'success';
        }
        if (result) {
            result.hidden = state !== 'success';
        }
        if (input) {
            if (state === 'sending') {
                input.setAttribute('readonly', '');
            } else {
                input.removeAttribute('readonly');
            }
        }
        if (submit) {
            submit.classList.toggle('loading', state === 'sending');
            submit.setAttribute('aria-busy', state === 'sending' ? 'true' : 'false');
            if (state === 'sending') {
                submit.setAttribute('aria-disabled', 'true');
            } else {
                submit.removeAttribute('aria-disabled');
            }
        }
        if (field) {
            var invalid = state === 'error';
            field.classList.toggle('text-input_error', invalid);
            if (input) {
                input.setAttribute('aria-invalid', invalid ? 'true' : 'false');
            }
            if (message) {
                message.textContent = invalid ? (options.error || message.textContent || '') : '';
                message.classList.toggle('hidden', !invalid);
            }
        }
        if (state === 'success') {
            var text = root.querySelector('[data-offer-subscribe-success-text]');
            var email = options.email || (input ? input.value : '');
            if (text && text.dataset.template && email) {
                text.textContent = text.dataset.template.replace('%email%', email);
            }
        }
        if (form && state === 'default') {
            form.removeAttribute('data-busy');
        }
    }

    function showConsentError(root, visible) {
        var note = root.querySelector('[data-offer-subscribe-consent-error]');
        var box = root.querySelector('input[name="consent"]');
        if (note) {
            note.hidden = !visible;
        }
        if (box) {
            box.setAttribute('aria-invalid', visible ? 'true' : 'false');
        }
    }

    document.addEventListener('submit', function (e) {
        var form = e.target.closest ? e.target.closest('[data-offer-subscribe-form]') : null;
        if (!form) {
            return;
        }
        var root = form.closest('[data-offer-subscribe]');
        if (!root || root.dataset.state === 'sending') {
            e.preventDefault();
            return;
        }
        var input = form.querySelector('input[name="email"]');
        var box = form.querySelector('input[name="consent"]');
        var email = input ? input.value.trim() : '';
        var errorText = root.querySelector('.text-input__error-message');
        var defaultError = (root.dataset.errorText || (errorText && errorText.textContent) || 'Введите верную почту');
        if (!root.dataset.errorText) {
            root.dataset.errorText = defaultError;
        }
        var consentOk = !box || box.checked;
        var emailOk = EMAIL.test(email);
        showConsentError(root, !consentOk);
        if (!emailOk) {
            e.preventDefault();
            setState(root, 'error', { error: defaultError });
            if (input) {
                input.focus();
            }
            return;
        }
        if (!consentOk) {
            e.preventDefault();
            setState(root, 'default');
            if (box) {
                box.focus();
            }
            return;
        }
        setState(root, 'sending');
        var event = new CustomEvent('offer-subscribe:submit', { bubbles: true, cancelable: true, detail: { email: email, form: form } });
        if (root.dispatchEvent(event)) {
            return; // обычная отправка формы
        }
        e.preventDefault();
    });

    window.SfOfferSubscribe = { setState: setState };
})();
