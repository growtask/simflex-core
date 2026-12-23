<?php

namespace Simflex\Core\Layout\Components\Promo\PromoOffers\PromoOffersPush;

use Simflex\Core\Layout\LayoutBase;

/**
 * Карточка запроса разрешения на push (Figma: Promo/Offers/push): предложение, кнопки «Разрешить» и «Не сейчас»; после
 * ответа - «Уведомления включены» или «Уведомления заблокированы». Состояние от сервера - `$state`. Скрипт (при `auto`)
 * по `Notification.permission` сразу показывает нужное состояние, по «Разрешить» вызывает окно разрешения браузера и
 * переключает карточку, «Не сейчас» и «Закрыть» скрывают её и запоминают (`localStorage`, ключ `simflex:offer-push`); если
 * браузер не умеет push, карточка скрывается. Подписку на сервере делает код сайта по событию `offer-push:result`
 * (`detail.permission`: granted | denied | default). Показывать карточку стоит после первого заказа или сохранённого товара.
 *
 * Классы-связи с Figma: .offer-push (push), __top (top), __marker (marker), __text (text), __title, __desc, __close
 * (close), __actions (actions).
 */
class Layout extends LayoutBase
{
    /** Тексты состояний по умолчанию */
    private const TEXTS = [
        'default' => [
            'title' => 'Узнавайте о скидках',
            'text' => 'Только полезное: скидки, статус заказа и снижение цен.',
            'primary' => 'Разрешить',
            'secondary' => 'Не сейчас',
        ],
        'allowed' => [
            'title' => 'Уведомления включены',
            'text' => 'Типы можно поменять в настройках.',
            'primary' => '',
            'secondary' => 'Настройки',
        ],
        'blocked' => [
            'title' => 'Уведомления заблокированы',
            'text' => 'Разрешите их в настройках сайта в браузере.',
            'primary' => 'Как включить',
            'secondary' => 'Закрыть',
        ],
    ];

    /**
     * @param array<string,array<string,string>> $texts Свои тексты по состояниям: `['default' => ['title' =>, 'text' =>,
     *        'primary' =>, 'secondary' =>], 'allowed' => [...], 'blocked' => [...]]`; отсутствующие берутся по умолчанию
     * @param string $helpLink Адрес справки «Как включить» (состояние blocked); пусто - кнопка без перехода
     * @param string $settingsLink Адрес настроек уведомлений («Настройки», состояние allowed); пусто - кнопка
     * @param string $closeLabel Доступное имя крестика
     * @param bool $auto Включить скрипт: брать состояние из браузера, запрашивать разрешение, запоминать закрытие
     * @param string $className Дополнительные CSS-классы
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoOffersPush(
        PromoOffersPushState $state = PromoOffersPushState::Default,
        array                $texts = [],
        string               $helpLink = '',
        string               $settingsLink = '',
        string               $closeLabel = 'Закрыть',
        bool                 $auto = true,
        PromoOffersPushTheme $theme = PromoOffersPushTheme::Light,
        string               $className = '',
        array                $attributes = []
    ): string {
        $variants = [];
        foreach (self::TEXTS as $key => $defaults) {
            $variants[$key] = array_merge($defaults, array_filter(
                (array)($texts[$key] ?? []),
                static fn($value) => is_string($value)
            ));
        }

        return static::draw(compact('variants', 'helpLink', 'settingsLink', 'closeLabel', 'auto', 'className', 'attributes') + [
            'state' => $state->value,
            'theme' => $theme->value,
        ]);
    }
}
