<?php

namespace Simflex\Core\Layout\Components\Promo\Page\PageCategory;

use Simflex\Core\Layout\Components\Promo\Page\PageMain\Layout as PageMain;
use Simflex\Core\Layout\Components\Promo\Page\PageMain\PageMainTheme;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Баннер страницы категории (Figma: Promo/Page/category): низкий вариант PageMain - картинка, заголовок и описание
 * по центру, кнопка внизу слева, стрелки и шаги. Слайдер, свайп и автопрокрутка те же (script.js PageMain). Кнопки по центру
 * нет: адрес и текст кнопки слайда (`buttonText`, `buttonLink`) выводятся слева, если не заданы `leftText` и `leftLink`.
 *
 * Классы-связи с Figma: .page-main.page-category (category), остальные слои как у PageMain.
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{title?:string,text?:string,image?:string,alt?:string,buttonText?:string,buttonLink?:string,leftText?:string,leftLink?:string}> $slides
     *        Слайды, как у PageMain
     * @param string $className Дополнительные CSS-классы
     * @param string $label Доступное имя карусели
     * @param bool $autoplay Автопрокрутка
     * @param int $interval Пауза автопрокрутки, мс
     * @param int $headingLevel Уровень заголовка слайда (1 для страницы категории)
     * @param bool $arrows Стрелки слайдов (переключатель buttons-slide)
     * @param bool $steps Индикатор шагов (переключатель steps)
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPageCategory(
        array             $slides = [],
        string            $className = '',
        string            $label = 'Слайдер категории',
        bool              $autoplay = true,
        int               $interval = 6000,
        int               $headingLevel = 1,
        PageCategoryTheme $theme = PageCategoryTheme::Light,
        bool              $arrows = true,
        bool              $steps = true,
        array             $attributes = []
    ): string {
        // Свои стили категории подключаются, хотя разметку рисует PageMain
        LayoutManager::useLayout(static::class);

        $slides = array_map(static function ($slide) {
            if (is_array($slide)) {
                $slide['leftText'] = $slide['leftText'] ?? $slide['buttonText'] ?? '';
                $slide['leftLink'] = $slide['leftLink'] ?? $slide['buttonLink'] ?? '';
            }
            return $slide;
        }, $slides);

        return PageMain::drawPageMain(
            slides: $slides,
            className: trim('page-category ' . $className),
            label: $label,
            autoplay: $autoplay,
            interval: $interval,
            headingLevel: $headingLevel,
            theme: PageMainTheme::from($theme->value),
            arrows: $arrows,
            steps: $steps,
            centerButton: false,
            attributes: $attributes
        );
    }
}
