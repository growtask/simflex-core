/**
 * Карточки запроса push (.offer-push[data-offer-push-auto]): по Notification.permission показывают состояние default,
 * allowed или blocked (шаблоны состояний лежат в <template data-offer-push-state>), «Разрешить» вызывает окно
 * разрешения браузера и переключает карточку, «Не сейчас», «Закрыть» и крестик скрывают её и запоминают в localStorage
 * `simflex:offer-push`. Браузер без push: карточка скрыта. На карточку приходит `offer-push:result`
 * (detail.permission: granted | denied | default), подписку на сервере делает код сайта. Без библиотек.
 */
(function () {
    var KEY = 'simflex:offer-push';
    var STATES = { granted: 'allowed', denied: 'blocked', 'default': 'default' };

    function dismissed() {
        try {
            return localStorage.getItem(KEY) === '1';
        } catch (e) {
            return false;
        }
    }

    function remember() {
        try {
            localStorage.setItem(KEY, '1');
        } catch (e) { /* хранилище недоступно */ }
    }

    function show(root, state) {
        var tpl = root.querySelector('template[data-offer-push-state="' + state + '"]');
        var body = root.querySelector('[data-offer-push-body]');
        if (!tpl || !body) {
            return;
        }
        body.innerHTML = '';
        body.appendChild(tpl.content.cloneNode(true));
        root.className = root.className.replace(/offer-push-state_\w+/, 'offer-push-state_' + state);
        root.setAttribute('data-offer-push', state);
    }

    function init(root) {
        if (root.__offerPush) {
            return;
        }
        root.__offerPush = true;

        if (!('Notification' in window)) {
            root.hidden = true;
            return;
        }
        if (dismissed()) {
            root.hidden = true;
            return;
        }
        show(root, STATES[Notification.permission] || 'default');

        root.addEventListener('click', function (e) {
            if (e.target.closest('[data-offer-push-close]')) {
                remember();
                root.hidden = true;
            } else if (e.target.closest('[data-offer-push-allow]')) {
                Notification.requestPermission().then(function (permission) {
                    show(root, STATES[permission] || 'default');
                    root.dispatchEvent(new CustomEvent('offer-push:result', { bubbles: true, detail: { permission: permission } }));
                });
            }
        });
    }

    function initAll() {
        document.querySelectorAll('[data-offer-push-auto]').forEach(init);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAll);
    } else {
        initAll();
    }
})();
