/**
 * Секция событий (.event-feed[data-event-feed]): «Повторить» ставит aria-busy и шлёт на секцию `event-feed:retry`;
 * загрузку ведёт код сайта и по её итогу вызывает `window.SfEventFeed.setState(root, 'default' | 'error')`
 * (снимает aria-busy, переключает список и ошибку). Без библиотек.
 */
(function () {
    if (window.SfEventFeed) {
        return;
    }

    function setState(root, state) {
        var content = root.querySelector('[data-event-feed-content]');
        var error = root.querySelector('[data-event-feed-error]');
        var retry = root.querySelector('[data-event-feed-retry]');

        root.className = root.className.replace(/event-feed-state_\w+/, 'event-feed-state_' + state);
        root.dataset.state = state;
        root.setAttribute('aria-busy', 'false');
        if (content) {
            content.hidden = state === 'error';
        }
        if (error) {
            error.hidden = state !== 'error';
        }
        if (retry) {
            retry.removeAttribute('aria-disabled');
            retry.disabled = false;
            retry.removeAttribute('aria-busy');
        }
    }

    document.addEventListener('click', function (e) {
        var retry = e.target.closest ? e.target.closest('[data-event-feed-retry]') : null;
        if (!retry || retry.disabled) {
            return;
        }
        var root = retry.closest('[data-event-feed]');
        if (!root) {
            return;
        }
        root.setAttribute('aria-busy', 'true');
        retry.disabled = true;
        retry.setAttribute('aria-busy', 'true');
        root.dispatchEvent(new CustomEvent('event-feed:retry', { bubbles: true }));
    });

    window.SfEventFeed = { setState: setState };
})();
