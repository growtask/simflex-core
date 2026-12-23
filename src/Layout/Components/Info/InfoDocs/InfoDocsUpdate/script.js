/*
 * Уведомление о новой версии (InfoDocsUpdate): «Принять» посылает на блоке событие info:update-accept. Блок убирает скрипт
 * уведомления ядра, поэтому событие ловится раньше — на погружении.
 */
(() => {
    if (window.InfoUpdateReady) {
        return;
    }
    window.InfoUpdateReady = true;

    document.addEventListener('click', (event) => {
        event.target.closest?.('[data-info-update-accept]')?.closest('[data-sf-notice]')
            ?.dispatchEvent(new CustomEvent('info:update-accept', {bubbles: true}));
    }, true);
})();
