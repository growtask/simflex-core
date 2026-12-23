/*
 * Реквизиты (InfoDocsRequisites): кнопка копирует значение, на 1,5 с меняет значок на галочку и объявляет «Скопировано».
 * Без доступа к буферу обмена (страница не по https) значение выделяется, чтобы скопировать его вручную.
 * Событие info:copy ({detail: {value}}) на кнопке после копирования.
 */
(() => {
    if (window.InfoRequisitesReady) {
        return;
    }
    window.InfoRequisitesReady = true;

    const timers = new WeakMap();
    const icon = (button, from, to) => {
        const use = button.querySelector('use');
        use?.setAttribute('href', use.getAttribute('href').replace(`#icon-${from}`, `#icon-${to}`));
    };

    document.addEventListener('click', async (event) => {
        const button = event.target.closest?.('[data-info-copy]');
        if (!button) {
            return;
        }
        const value = button.dataset.infoCopy;
        const status = button.closest('.info-requisites')?.querySelector('.info-requisites__status');
        try {
            await navigator.clipboard.writeText(value);
        } catch {
            const text = button.closest('.info-requisites__data')?.querySelector('.info-requisites__value');
            if (text) {
                window.getSelection().selectAllChildren(text);
            }
            return;
        }
        clearTimeout(timers.get(button));
        icon(button, 'copy', 'check');
        if (status) {
            status.textContent = 'Скопировано';
        }
        timers.set(button, setTimeout(() => {
            icon(button, 'check', 'copy');
            if (status) {
                status.textContent = '';
            }
        }, 1500));
        button.dispatchEvent(new CustomEvent('info:copy', {bubbles: true, detail: {value}}));
    });
})();
