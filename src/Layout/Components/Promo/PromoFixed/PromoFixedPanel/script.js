/**
 * Закреплённая панель (.fixed-panel[data-fixed-panel]): открытие и закрытие (кнопка, крестик, Esc, возврат фокуса на
 * кнопку), фильтры по виду события, «Прочитать все», счётчик непрочитанных, пустое состояние. Выбор посетителя
 * (закрытые и прочитанные карточки по data-event-id) хранится в localStorage `simflex:fixed-events` ({closed:[], read:[]}),
 * доступ к хранилищу под try/catch. На панель приходят события `fixed-event:close` и `fixed-event:read` от карточек;
 * кнопка «Повторить» состояния error шлёт на панель `fixed-panel:retry` (всплывает). Без библиотек.
 */
(function () {
    var KEY = 'simflex:fixed-events';

    function load() {
        try {
            var data = JSON.parse(localStorage.getItem(KEY) || '{}') || {};
            return { closed: data.closed || [], read: data.read || [] };
        } catch (e) {
            return { closed: [], read: [] };
        }
    }

    function save(store) {
        try {
            localStorage.setItem(KEY, JSON.stringify(store));
        } catch (e) { /* хранилище недоступно: выбор живёт до перезагрузки */ }
    }

    function add(list, id) {
        if (id && list.indexOf(id) === -1) {
            list.push(id);
        }
    }

    function init(root) {
        if (root.__fixedPanel) {
            return;
        }
        root.__fixedPanel = true;

        var button = root.querySelector('.fixed-panel__button');
        var trigger = root.querySelector('[data-fixed-panel-open]');
        var panel = root.querySelector('[data-fixed-panel-panel]');
        var counter = root.querySelector('[data-fixed-panel-counter]');
        var empty = root.querySelector('[data-fixed-panel-empty]');
        var scroll = root.querySelector('.fixed-panel__scroll');
        var readAll = root.querySelector('[data-fixed-panel-read]');
        var chips = Array.prototype.slice.call(root.querySelectorAll('[data-fixed-panel-filter]'));
        var store = load();
        var filter = 'all';

        function cards() {
            return Array.prototype.slice.call(root.querySelectorAll('.fixed-event[data-fixed-event]'));
        }

        // Применить сохранённый выбор
        cards().forEach(function (card) {
            var id = card.dataset.eventId;
            if (id && store.closed.indexOf(id) !== -1) {
                card.setAttribute('data-closed', '');
                card.hidden = true;
            }
            if (id && store.read.indexOf(id) !== -1 && window.SfFixedEvent) {
                window.SfFixedEvent.markRead(card);
            }
        });

        function update() {
            var list = cards();
            var visible = 0;
            var unread = 0;
            list.forEach(function (card) {
                var closed = card.hasAttribute('data-closed');
                var match = filter === 'all' || card.dataset.fixedEvent === filter;
                card.hidden = closed || !match;
                if (!card.hidden) {
                    visible++;
                }
                if (!closed && card.hasAttribute('data-unread')) {
                    unread++;
                }
            });
            if (counter) {
                counter.textContent = unread > 99 ? '99+' : String(unread);
                counter.hidden = unread === 0;
            }
            if (readAll) {
                readAll.hidden = unread === 0;
            }
            if (empty && list.length) {
                empty.hidden = visible > 0;
                if (scroll) {
                    scroll.hidden = visible === 0;
                }
            }
        }

        function open() {
            if (!panel) {
                return;
            }
            panel.hidden = false;
            if (button) {
                button.hidden = true;
            }
            root.classList.add('fixed-panel_open');
            var close = panel.querySelector('[data-fixed-panel-close]');
            if (close) {
                close.focus();
            }
        }

        function close() {
            if (!panel) {
                return;
            }
            panel.hidden = true;
            if (button) {
                button.hidden = false;
            }
            root.classList.remove('fixed-panel_open');
            if (trigger) {
                trigger.focus();
            }
        }

        root.addEventListener('click', function (e) {
            if (e.target.closest('[data-fixed-panel-open]')) {
                open();
            } else if (e.target.closest('[data-fixed-panel-close]')) {
                close();
            } else if (e.target.closest('[data-fixed-panel-read]')) {
                cards().forEach(function (card) {
                    if (window.SfFixedEvent) {
                        window.SfFixedEvent.markRead(card);
                    }
                });
            } else if (e.target.closest('[data-fixed-panel-retry]')) {
                root.dispatchEvent(new CustomEvent('fixed-panel:retry', { bubbles: true }));
            } else {
                var chip = e.target.closest('[data-fixed-panel-filter]');
                if (chip) {
                    filter = chip.dataset.fixedPanelFilter;
                    chips.forEach(function (item) {
                        var active = item === chip;
                        item.classList.toggle('fixed-panel__chip_active', active);
                        item.setAttribute('aria-pressed', active ? 'true' : 'false');
                    });
                    update();
                }
            }
        });

        root.addEventListener('fixed-event:close', function (e) {
            add(store.closed, e.detail && e.detail.id);
            save(store);
            update();
        });

        root.addEventListener('fixed-event:read', function (e) {
            add(store.read, e.detail && e.detail.id);
            save(store);
            update();
        });

        root.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && panel && !panel.hidden && !root.classList.contains('fixed-panel_inline')) {
                e.stopPropagation();
                close();
            }
        });

        update();
    }

    function initAll() {
        document.querySelectorAll('[data-fixed-panel]').forEach(init);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAll);
    } else {
        initAll();
    }
})();
