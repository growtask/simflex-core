/**
 * Плавающие кнопки (.offer-float[data-offer-float]): кнопка «наверх» появляется после прокрутки на data-show-after px и
 * плавно возвращает страницу к началу (при prefers-reduced-motion мгновенно). Без библиотек.
 */
(function () {
    function init(root) {
        if (root.__offerFloat) {
            return;
        }
        root.__offerFloat = true;
        var top = root.querySelector('[data-offer-float-top]');
        if (!top) {
            return;
        }
        var after = parseInt(root.dataset.showAfter || '400', 10);
        var inline = root.classList.contains('offer-float_inline');

        function update() {
            if (!inline) {
                top.hidden = (window.pageYOffset || document.documentElement.scrollTop) < after;
            }
        }

        top.addEventListener('click', function () {
            var still = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
            window.scrollTo({ top: 0, behavior: still ? 'auto' : 'smooth' });
        });
        window.addEventListener('scroll', update, { passive: true });
        update();
    }

    function initAll() {
        document.querySelectorAll('[data-offer-float]').forEach(init);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAll);
    } else {
        initAll();
    }
})();
