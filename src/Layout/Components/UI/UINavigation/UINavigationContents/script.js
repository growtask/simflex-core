/*
 * Навигация по статье (UINavigationContents): кнопка «Скрыть» / «Показать» сворачивает ссылки (aria-expanded, текст из
 * data-show и data-hide), ссылка раздела, который сейчас на экране, получает aria-current="location".
 * Раздел берётся по якорю ссылки (#id заголовка); текущим считается последний заголовок выше линии в 30 % высоты окна.
 * Событие navigation:contents ({detail: {open}}) на блоке при сворачивании.
 */
(() => {
    if (window.NavigationContentsReady) {
        return;
    }
    window.NavigationContentsReady = true;

    const ROOT = '[data-navigation-contents]';

    const label = (button, text) => {
        const node = [...button.querySelectorAll('*')].find((el) => el.children.length === 0 && el.textContent.trim() !== '');
        if (node) {
            node.textContent = text;
        }
    };

    document.addEventListener('click', (event) => {
        const button = event.target.closest('[data-navigation-contents-toggle]');
        const root = button?.closest(ROOT);
        if (!root) {
            return;
        }
        const open = !root.classList.contains('navigation-contents_open');
        root.classList.toggle('navigation-contents_open', open);
        root.querySelector('.navigation-contents__links')?.toggleAttribute('hidden', !open);
        button.setAttribute('aria-expanded', open ? 'true' : 'false');
        label(button, open ? button.dataset.hide : button.dataset.show);
        root.dispatchEvent(new CustomEvent('navigation:contents', {detail: {open}}));
    });

    const update = (root) => {
        const links = [...root.querySelectorAll('.navigation-contents__item a[href^="#"]')];
        const line = window.innerHeight * 0.3;
        let current = null;
        for (const link of links) {
            const id = decodeURIComponent(link.getAttribute('href').slice(1));
            const target = id ? document.getElementById(id) : null;
            if (target && target.getBoundingClientRect().top <= line) {
                current = link;
            }
        }
        for (const link of links) {
            if (link === current) {
                link.setAttribute('aria-current', 'location');
            } else {
                link.removeAttribute('aria-current');
            }
        }
    };

    let queued = false;
    const schedule = () => {
        if (queued) {
            return;
        }
        queued = true;
        requestAnimationFrame(() => {
            queued = false;
            document.querySelectorAll(ROOT).forEach(update);
        });
    };

    window.addEventListener('scroll', schedule, {passive: true});
    window.addEventListener('resize', schedule);
    document.addEventListener('DOMContentLoaded', schedule);
})();
