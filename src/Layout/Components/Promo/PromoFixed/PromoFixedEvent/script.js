/**
 * Карточки событий (.fixed-event[data-fixed-event]): крестик скрывает карточку и шлёт на неё событие
 * `fixed-event:close` (всплывает), переход по ссылке или основному действию снимает точку «не прочитано» и шлёт
 * `fixed-event:read`. detail: { id } из data-event-id. Запоминание выбора - в PromoFixedPanel. Без библиотек.
 */
(function () {
    if (window.__fixedEventInit) {
        return;
    }
    window.__fixedEventInit = true;

    function emit(card, name) {
        card.dispatchEvent(new CustomEvent(name, { bubbles: true, detail: { id: card.dataset.eventId || '' } }));
    }

    window.SfFixedEvent = {
        /** Прочитано: убрать точку и атрибут */
        markRead: function (card) {
            if (!card.hasAttribute('data-unread')) {
                return;
            }
            card.removeAttribute('data-unread');
            var dot = card.querySelector('.fixed-event__unread');
            if (dot) {
                dot.remove();
            }
            emit(card, 'fixed-event:read');
        },
        /** Закрыть: скрыть карточку */
        close: function (card) {
            card.setAttribute('data-closed', '');
            card.hidden = true;
            emit(card, 'fixed-event:close');
        }
    };

    document.addEventListener('click', function (e) {
        var card = e.target.closest ? e.target.closest('.fixed-event[data-fixed-event]') : null;
        if (!card) {
            return;
        }
        if (e.target.closest('[data-fixed-event-close]')) {
            window.SfFixedEvent.close(card);
        } else if (e.target.closest('[data-fixed-event-link]')) {
            window.SfFixedEvent.markRead(card);
        }
    });
})();
