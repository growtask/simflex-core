/**
 * Модуль опроса (.offer-survey[data-offer-survey]): выбор оценки звёздами (мышь, клавиши стрелок, Home/End) открывает
 * комментарий и кнопки; «Отправить» шлёт отменяемое событие `offer-survey:submit` (detail: { rating, comment }),
 * «Пропустить» - `offer-survey:skip`. Если код сайта отменил submit (preventDefault), он отправляет данные сам и показывает
 * итог через `window.SfOfferSurvey.setState(root, 'sent' | 'error' | 'rated', { error })`; иначе форма уходит обычным POST.
 * Без библиотек.
 */
(function () {
    if (window.SfOfferSurvey) {
        return;
    }

    function stars(root) {
        return Array.prototype.slice.call(root.querySelectorAll('[data-offer-survey-star]'));
    }

    function paint(root, rating) {
        stars(root).forEach(function (star, index) {
            var value = index + 1;
            star.classList.toggle('offer-survey__star_on', value <= rating);
            star.setAttribute('aria-checked', value === rating ? 'true' : 'false');
            star.tabIndex = (rating === 0 ? value === 1 : value === rating) ? 0 : -1;
        });
        var field = root.querySelector('[data-offer-survey-value]');
        if (field) {
            field.value = String(rating);
        }
    }

    function setState(root, state, options) {
        options = options || {};
        var view = root.querySelector('[data-offer-survey-view]');
        var done = root.querySelector('[data-offer-survey-done]');
        var form = root.querySelector('[data-offer-survey-form]');
        var field = root.querySelector('.offer-survey__comment');
        var message = field ? field.querySelector('.text-input__error-message') : null;
        var input = root.querySelector('input[name="comment"]');
        var invalid = state === 'error';

        root.className = root.className.replace(/offer-survey-state_\w+/, 'offer-survey-state_' + state);
        root.dataset.state = state;
        if (view) {
            view.hidden = state === 'sent';
        }
        if (done) {
            done.hidden = state !== 'sent';
        }
        if (form) {
            form.hidden = state === 'default';
        }
        if (field) {
            field.classList.toggle('text-input_error', invalid);
            if (input) {
                input.setAttribute('aria-invalid', invalid ? 'true' : 'false');
            }
            if (message) {
                if (invalid && options.error) {
                    root.dataset.errorText = options.error;
                }
                message.textContent = invalid ? (root.dataset.errorText || message.textContent) : '';
                message.classList.toggle('hidden', !invalid);
            }
        }
    }

    function choose(root, rating) {
        paint(root, rating);
        if (root.dataset.state === 'default' || root.dataset.state === 'rated' || root.dataset.state === 'error') {
            setState(root, root.dataset.state === 'default' ? 'rated' : root.dataset.state);
        }
        root.dispatchEvent(new CustomEvent('offer-survey:rate', { bubbles: true, detail: { rating: rating } }));
    }

    document.addEventListener('click', function (e) {
        var star = e.target.closest ? e.target.closest('[data-offer-survey-star]') : null;
        if (star) {
            var root = star.closest('[data-offer-survey]');
            choose(root, parseInt(star.dataset.offerSurveyStar, 10));
            return;
        }
        var skip = e.target.closest ? e.target.closest('[data-offer-survey-skip]') : null;
        if (skip) {
            skip.closest('[data-offer-survey]').dispatchEvent(new CustomEvent('offer-survey:skip', { bubbles: true }));
        }
    });

    document.addEventListener('keydown', function (e) {
        var star = e.target.closest ? e.target.closest('[data-offer-survey-star]') : null;
        if (!star) {
            return;
        }
        var root = star.closest('[data-offer-survey]');
        var list = stars(root);
        var index = list.indexOf(star);
        var next = -1;
        if (e.key === 'ArrowRight' || e.key === 'ArrowDown') {
            next = Math.min(index + 1, list.length - 1);
        } else if (e.key === 'ArrowLeft' || e.key === 'ArrowUp') {
            next = Math.max(index - 1, 0);
        } else if (e.key === 'Home') {
            next = 0;
        } else if (e.key === 'End') {
            next = list.length - 1;
        }
        if (next < 0) {
            return;
        }
        e.preventDefault();
        choose(root, next + 1);
        list[next].focus();
    });

    document.addEventListener('submit', function (e) {
        var form = e.target.closest ? e.target.closest('[data-offer-survey-form]') : null;
        if (!form) {
            return;
        }
        var root = form.closest('[data-offer-survey]');
        var rating = parseInt((form.querySelector('[data-offer-survey-value]') || {}).value, 10) || 0;
        var input = form.querySelector('input[name="comment"]');
        if (!rating) {
            e.preventDefault();
            return;
        }
        var event = new CustomEvent('offer-survey:submit', {
            bubbles: true,
            cancelable: true,
            detail: { rating: rating, comment: input ? input.value.trim() : '' }
        });
        if (!root.dispatchEvent(event)) {
            e.preventDefault();
        }
    });

    window.SfOfferSurvey = { setState: setState };
})();
