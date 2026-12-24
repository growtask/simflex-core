/*
 * Прогресс чтения (UINavigationProgress): значение - доля прокрутки статьи (селектор в data-navigation-progress) или всей страницы.
 * 0 - статья ещё ниже верхнего края окна, 100 - её нижний край показался внизу окна.
 */
(() => {
    if (window.NavigationProgressReady) {
        return;
    }
    window.NavigationProgressReady = true;

    const update = (root) => {
        const selector = root.dataset.navigationProgress;
        const target = selector ? document.querySelector(selector) : document.documentElement;
        const line = root.querySelector('.progress__line');
        if (!target || !line) {
            return;
        }
        const rect = target.getBoundingClientRect();
        const path = rect.height - window.innerHeight;
        const value = Math.round(Math.min(1, Math.max(0, path > 0 ? -rect.top / path : (rect.bottom <= window.innerHeight ? 1 : 0))) * 100);
        line.style.width = `${value}%`;
        root.querySelector('[role="progressbar"]')?.setAttribute('aria-valuenow', String(value));
    };

    let queued = false;
    const schedule = () => {
        if (queued) {
            return;
        }
        queued = true;
        requestAnimationFrame(() => {
            queued = false;
            document.querySelectorAll('[data-navigation-progress]').forEach(update);
        });
    };

    window.addEventListener('scroll', schedule, {passive: true});
    window.addEventListener('resize', schedule);
    document.addEventListener('DOMContentLoaded', schedule);
})();
