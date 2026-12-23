<?php

namespace Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageCategory;

use Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageMain\Layout as PromoPageMain;
use Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageMain\PromoPageMainTheme;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Баннер страницы категории (Figma: Promo/Page/category): низкий вариант PromoPageMain - картинка, заголовок и описание
 * по центру, кнопка внизу слева, стрелки и шаги. Слайдер, свайп и автопрокрутка те же (script.js PromoPageMain). Кнопки по центру
 * нет: адрес и текст кнопки слайда (`buttonText`, `buttonLink`) выводятся слева, если не заданы `leftText` и `leftLink`.
 *
 * Классы-связи с Figma: .page-main.page-category (category), остальные слои как у PromoPageMain.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{title?:string,text?:string,image?:string,alt?:string,buttonText?:string,buttonLink?:string,leftText?:string,leftLink?:string}> $slides
     *        Слайды, как у PromoPageMain
     * @param string $className Дополнительные CSS-классы
     * @param string $label Доступное имя карусели
     * @param bool $autoplay Автопрокрутка
     * @param int $interval Пауза автопрокрутки, мс
     * @param int $headingLevel Уровень заголовка слайда (1 для страницы категории)
     * @param bool $arrows Стрелки слайдов (переключатель buttons-slide)
     * @param bool $steps Индикатор шагов (переключатель steps)
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoPageCategory(
        array                  $slides = [],
        string                 $className = '',
        string                 $label = 'Слайдер категории',
        bool                   $autoplay = true,
        int                    $interval = 6000,
        int                    $headingLevel = 1,
        PromoPageCategoryTheme $theme = PromoPageCategoryTheme::Light,
        bool                   $arrows = true,
        bool                   $steps = true,
        array                  $attributes = []
    ): string {
        // Свои стили категории подключаются, хотя разметку рисует PromoPageMain
        LayoutManager::useLayout(static::class);

        $slides = array_map(static function ($slide) {
            if (is_array($slide)) {
                $slide['leftText'] = $slide['leftText'] ?? $slide['buttonText'] ?? '';
                $slide['leftLink'] = $slide['leftLink'] ?? $slide['buttonLink'] ?? '';
            }
            return $slide;
        }, $slides);

        return PromoPageMain::drawPromoPageMain(
            slides: $slides,
            className: trim('page-category ' . $className),
            label: $label,
            autoplay: $autoplay,
            interval: $interval,
            headingLevel: $headingLevel,
            theme: PromoPageMainTheme::from($theme->value),
            arrows: $arrows,
            steps: $steps,
            centerButton: false,
            attributes: $attributes
        );
    }
}
