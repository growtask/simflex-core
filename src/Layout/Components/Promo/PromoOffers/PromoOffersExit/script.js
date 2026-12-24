/**
 * Автопоказ окна для уходящего посетителя (.offer-exit[data-offer-exit-modal="<id окна>"]): один раз за визит
 * (sessionStorage `simflex:offer-exit`) открывает окно BaseModalMain через window.SimflexModal.open(id).
 * Компьютер: курсор ушёл за верхний край страницы. Телефон (грубый указатель): посетитель вернулся на вкладку после паузы.
 * Включается через `data-offer-exit-delay` секунд после загрузки. События на модуле: offer-exit:show, offer-exit:use,
 * offer-exit:decline. Без библиотек.
 */
(function () {
    if (window.__offerExitInit) {
        return;
    }
    window.__offerExitInit = true;

    var KEY = 'simflex:offer-exit';
    var start = Date.now();

    function shown() {
        try {
            return sessionStorage.getItem(KEY) === '1';
        } catch (e) {
            return false;
        }
    }

    function mark() {
        try {
            sessionStorage.setItem(KEY, '1');
        } catch (e) { /* хранилище недоступно */ }
    }

    function target() {
        var root = document.querySelector('[data-offer-exit-modal]');
        if (!root || !window.SimflexModal) {
            return null;
        }
        var delay = parseInt(root.dataset.offerExitDelay, 10) || 0;
        if (Date.now() - start < delay * 1000 || shown() || window.SimflexModal.isOpen()) {
            return null;
        }
        return root;
    }

    function show() {
        var root = target();
        if (!root) {
            return;
        }
        mark();
        window.SimflexModal.open(root.dataset.offerExitModal);
        root.dispatchEvent(new CustomEvent('offer-exit:show', { bubbles: true }));
    }

    document.documentElement.addEventListener('mouseleave', function (e) {
        if (e.clientY <= 0 && !window.matchMedia('(pointer: coarse)').matches) {
            show();
        }
    });

    document.addEventListener('visibilitychange', function () {
        if (document.visibilityState === 'visible' && window.matchMedia('(pointer: coarse)').matches) {
            show();
        }
    });

    document.addEventListener('click', function (e) {
        var button = e.target.closest ? e.target.closest('[data-offer-exit-use],[data-offer-exit-decline]') : null;
        if (!button) {
            return;
        }
        var root = button.closest('[data-offer-exit]');
        if (root) {
            root.dispatchEvent(new CustomEvent(button.hasAttribute('data-offer-exit-use') ? 'offer-exit:use' : 'offer-exit:decline', { bubbles: true }));
        }
    });
})();
