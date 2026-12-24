<?php

namespace Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffList;

use Simflex\Core\Layout\Components\Base\BaseSlider\BaseSliderMain\Layout as BaseSliderMain;
use Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffMain\Layout as ServicesTariffMain;
use Simflex\Core\Layout\Components\Services\ServicesTariff\ServicesTariffMain\ServicesTariffMainTheme;
use Simflex\Core\Layout\LayoutBase;

/**
 * Блок тарифов (Figma Services/Tariff/list): переключатель периода «Помесячно | В год» (UISelectorMain) и ряд карточек
 * ServicesTariffMain через 24. Переключатель меняет цены сразу у всех тарифов (класс tariff-list_period_year). На FullHD и HD
 * тарифы в ряд, на планшете и телефоне — слайдер (swiper) с точками, листается свайпом
 */
class Layout extends LayoutBase
{
    public static function initAssets(): void
    {
        BaseSliderMain::useSwiper();
        parent::initAssets();
    }

    /**
     * @param list<array<string,mixed>> $tariffs Тарифы: параметры ServicesTariffMain::drawServicesTariffMain() (name, price, year…)
     * @param string $monthText Подпись периода «за месяц»
     * @param string $yearText Подпись периода «за год»
     * @param string $yearBadge Бейдж у периода «за год» («-20%»); пусто — без него
     * @param bool $periods Переключатель периода; false — без него (цены за месяц)
     * @param string $className Дополнительные CSS-классы (tariff-list_view_mobile — вид телефона для витрины)
     */
    public static function drawServicesTariffList(
        array                    $tariffs,
        ServicesTariffListPeriod $period = ServicesTariffListPeriod::Month,
        ServicesTariffListTheme  $theme = ServicesTariffListTheme::Light,
        string                   $monthText = 'Помесячно',
        string                   $yearText = 'В год',
        string                   $yearBadge = '',
        bool                     $periods = true,
        string                   $className = '',
    ): string {
        $cards = [];
        foreach ($tariffs as $tariff) {
            if (is_array($tariff) && ($tariff['name'] ?? '') !== '') {
                $cards[] = ServicesTariffMain::drawServicesTariffMain(...$tariff + ['theme' => ServicesTariffMainTheme::from($theme->value)]);
            }
        }

        return static::draw([
            'cards' => $cards,
            'period' => $period->value,
            'theme' => $theme->value,
            'monthText' => $monthText,
            'yearText' => $yearText,
            'yearBadge' => $yearBadge,
            'periods' => $periods,
            'className' => $className,
        ]);
    }
}
