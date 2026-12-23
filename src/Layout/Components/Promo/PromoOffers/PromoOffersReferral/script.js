/**
 * Реферальная карточка (.offer-referral[data-offer-referral]): копирование ссылки (строка со ссылкой и кнопка «Ссылка»),
 * состояние copied на 2,5 с (`offer-referral:copy`, detail: { link }), кнопка «сообщение» открывает системное окно
 * navigator.share, если оно есть (иначе sms:), кнопка закрытия скрывает карточку (`offer-referral:close`). Без библиотек.
 */
(function () {
    if (window.__offerReferralInit) {
        return;
    }
    window.__offerReferralInit = true;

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

    function done(card) {
        var status = card.querySelector('.offer-referral__status');
        card.classList.remove('offer-referral-state_default');
        card.classList.add('offer-referral-state_copied');
        if (status) {
            status.textContent = status.dataset.copiedText || '';
        }
        card.dispatchEvent(new CustomEvent('offer-referral:copy', { bubbles: true, detail: { link: card.dataset.link } }));
        clearTimeout(card.__offerReferralTimer);
        card.__offerReferralTimer = setTimeout(function () {
            card.classList.remove('offer-referral-state_copied');
            card.classList.add('offer-referral-state_default');
            if (status) {
                status.textContent = '';
            }
        }, RESET);
    }

    document.addEventListener('click', function (e) {
        var target = e.target.closest ? e.target.closest('[data-offer-referral-copy],[data-offer-referral-share],[data-offer-referral-close]') : null;
        if (!target) {
            return;
        }
        var card = target.closest('[data-offer-referral]');
        if (!card) {
            return;
        }
        if (target.hasAttribute('data-offer-referral-close')) {
            card.hidden = true;
            card.dispatchEvent(new CustomEvent('offer-referral:close', { bubbles: true }));
            return;
        }
        var kind = target.getAttribute('data-offer-referral-share');
        if (kind === 'message' && navigator.share) {
            e.preventDefault();
            navigator.share({ text: card.dataset.message, url: card.dataset.link }).catch(function () { /* закрыто посетителем */ });
            return;
        }
        if (kind === 'mail' || kind === 'message') {
            return; // обычная ссылка mailto: / sms:
        }
        copy(card.dataset.link).then(function (ok) {
            if (ok) {
                done(card);
            }
        });
    });
})();
