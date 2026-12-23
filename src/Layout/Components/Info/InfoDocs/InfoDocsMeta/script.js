/* Шапка документа (InfoDocsMeta): кнопка «Печать» открывает печать страницы. */
(() => {
    if (window.InfoMetaReady) {
        return;
    }
    window.InfoMetaReady = true;

    document.addEventListener('click', (event) => {
        if (event.target.closest?.('[data-info-print]')) {
            window.print();
        }
    });
})();
