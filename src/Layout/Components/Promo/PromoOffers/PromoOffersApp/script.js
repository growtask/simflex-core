/**
 * Баннеры приложения (.offer-app[data-offer-app]): крестик скрывает баннер, при data-remember выбор хранится в
 * localStorage `simflex:offer-app` (с try/catch), закрытый баннер при загрузке скрыт. На баннер приходит
 * `offer-app:close`. Без библиотек.
 */
(function () {
    var KEY = 'simflex:offer-app';

    function closed() {
        try {
            return localStorage.getItem(KEY) === '1';
        } catch (e) {
            return false;
        }
    }

    function init(root) {
        if (root.__offerApp) {
            return;
        }
        root.__offerApp = true;
        var remember = root.hasAttribute('data-remember');
        if (remember && closed()) {
            root.hidden = true;
            return;
        }
        root.addEventListener('click', function (e) {
            if (!e.target.closest('[data-offer-app-close]')) {
                return;
            }
            root.hidden = true;
            if (remember) {
                try {
                    localStorage.setItem(KEY, '1');
                } catch (err) { /* хранилище недоступно */ }
            }
            root.dispatchEvent(new CustomEvent('offer-app:close', { bubbles: true }));
        });
    }

    function initAll() {
        document.querySelectorAll('[data-offer-app]').forEach(init);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAll);
    } else {
        initAll();
    }
})();
