/**
 * Карточки промокода (.offer-coupon[data-offer-coupon]): нажатие на строку кода копирует код в буфер обмена, карточка
 * получает состояние copied (подпись «Скопировано» читает скринридер через aria-live) и через 2,5 с возвращается;
 * на карточку приходит `offer-coupon:copy` (detail: { code }). Без Clipboard API код выделяется, чтобы его скопировали
 * вручную. Без библиотек.
 */
(function () {
    if (window.__offerCouponInit) {
        return;
    }
    window.__offerCouponInit = true;

    var RESET = 2500;

    function fallback(text) {
        var area = document.createElement('textarea');
        area.value = text;
        area.setAttribute('readonly', '');
        area.style.position = 'fixed';
        area.style.opacity = '0';
        document.body.appendChild(area);
        area.select();
        var ok = false;
        try {
            ok = document.execCommand('copy');
        } catch (e) { /* копирование недоступно */ }
        area.remove();
        return ok;
    }

    function copy(text) {
        if (navigator.clipboard && navigator.clipboard.writeText) {
            return navigator.clipboard.writeText(text).then(function () { return true; }, function () { return fallback(text); });
        }
        return Promise.resolve(fallback(text));
    }

    document.addEventListener('click', function (e) {
        var button = e.target.closest ? e.target.closest('[data-offer-coupon-copy]') : null;
        if (!button) {
            return;
        }
        var card = button.closest('.offer-coupon');
        var code = button.dataset.offerCouponCopy;
        copy(code).then(function (ok) {
            if (!ok || !card) {
                return;
            }
            var status = card.querySelector('.offer-coupon__status');
            card.classList.remove('offer-coupon-state_default');
            card.classList.add('offer-coupon-state_copied');
            if (status) {
                status.textContent = button.dataset.copiedText || '';
            }
            card.dispatchEvent(new CustomEvent('offer-coupon:copy', { bubbles: true, detail: { code: code } }));
            clearTimeout(card.__offerCouponTimer);
            card.__offerCouponTimer = setTimeout(function () {
                card.classList.remove('offer-coupon-state_copied');
                card.classList.add('offer-coupon-state_default');
                if (status) {
                    status.textContent = '';
                }
            }, RESET);
        });
    });
})();
