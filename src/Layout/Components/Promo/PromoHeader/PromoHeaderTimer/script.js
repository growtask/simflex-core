/**
 * Обратный отсчёт баннера (.header-timer[data-header-timer]): остаток считается по времени сервера, не посетителя.
 * Атрибуты корня: data-ends-at и data-now (секунды Unix: конец предложения и время сервера при выводе), data-time-label
 * (шаблон подписи для скринридера: дни, часы, минуты). Раз в секунду обновляет ячейки, раз в минуту - подпись
 * aria-label; по окончании скрывает баннер и шлёт на document событие header-timer:end. Закрытие и запоминание -
 * в script.js PromoHeaderStatic.
 */
(function () {
    function pad(value) {
        return String(value).padStart(2, '0');
    }

    function init(root) {
        if (root.__headerTimer) {
            return;
        }
        root.__headerTimer = true;

        var endsAt = parseInt(root.dataset.endsAt, 10) * 1000;
        var serverNow = parseInt(root.dataset.now, 10) * 1000;
        if (!endsAt || !serverNow) {
            return;
        }
        // Поправка часов посетителя к часам сервера
        var offset = serverNow - Date.now();
        var units = root.querySelectorAll('[data-timer-unit] .header-timer__value');
        var box = root.querySelector('[role="timer"]');
        var template = root.dataset.timeLabel || '';
        var lastMinute = -1;
        var timer = null;

        function tick() {
            var left = Math.max(0, Math.floor((endsAt - (Date.now() + offset)) / 1000));
            var parts = [Math.floor(left / 86400), Math.floor((left % 86400) / 3600), Math.floor((left % 3600) / 60), left % 60];
            units.forEach(function (unit, i) {
                var text = pad(parts[i]);
                if (unit.textContent !== text) {
                    unit.textContent = text;
                }
            });

            var minute = Math.floor(left / 60);
            if (box && template && minute !== lastMinute) {
                lastMinute = minute;
                box.setAttribute('aria-label', template.replace(/%(\d)\$d/g, function (all, n) {
                    return parts[parseInt(n, 10) - 1];
                }));
            }

            if (left <= 0) {
                window.clearInterval(timer);
                root.hidden = true;
                document.dispatchEvent(new CustomEvent('header-timer:end', { detail: { banner: root } }));
            }
        }

        tick();
        timer = window.setInterval(tick, 1000);
        // Скрытая вкладка не считает: при возвращении сразу сверяем время
        document.addEventListener('visibilitychange', function () {
            if (!document.hidden) {
                tick();
            }
        });
    }

    function initAll() {
        document.querySelectorAll('[data-header-timer]').forEach(init);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAll);
    } else {
        initAll();
    }
})();
