<?php

namespace Simflex\Core\Layout\Components\Promo\PromoPage\PromoPageMain;

use Simflex\Core\Layout\LayoutBase;

/**
 * Баннер-слайдер главной страницы (Figma: Promo/Page/main): картинка, предложение по центру, кнопка внизу слева,
 * стрелки внизу справа и индикатор шагов под баннером. Листание, свайп, клавиатура и автопрокрутка - в script.js.
 * Один слайд выводится без стрелок и индикатора. Первая картинка грузится сразу, остальные лениво.
 *
 * Переключатели Figma: content (заголовок, описание, кнопка по центру) - ключи слайда title, text, buttonText и buttonLink;
 * button-left - ключи leftText и leftLink; buttons-slide - параметр $arrows; steps - параметр $steps.
 * Кнопки по центру и слева на tablet и mobile не выводятся (в макете их нет).
 *
 * Классы-связи с Figma: .page-main (main), __viewport (banner-block), __img (img), __content (content), __title (title_h1),
 * __text (desc), __button (main по центру), __left (main слева), __arrows (buttons-slide), __steps (steps).
 */
class Layout extends LayoutBase
{
    /**
     * @param array<int,array{title?:string,text?:string,image?:string,alt?:string,buttonText?:string,buttonLink?:string,leftText?:string,leftLink?:string}> $slides
     *        Слайды: заголовок, описание, адрес картинки, alt картинки (по умолчанию пусто: картинка декоративная),
     *        кнопка по центру и кнопка слева (каждая выводится, если заданы и текст, и адрес). Слайд без заголовка и
     *        картинки пропускается
     * @param string $className Дополнительные CSS-классы
     * @param string $label Доступное имя карусели
     * @param bool $autoplay Автопрокрутка (останавливается при наведении, фокусе и prefers-reduced-motion)
     * @param int $interval Пауза автопрокрутки, мс
     * @param int $headingLevel Уровень заголовка слайда (1 для первого экрана главной)
     * @param string $prevLabel Имя стрелки «назад»
     * @param string $nextLabel Имя стрелки «вперёд»
     * @param string $slideLabel Шаблон подписи слайда: %1$d - номер, %2$d - всего
     * @param bool $arrows Стрелки слайдов (переключатель buttons-slide)
     * @param bool $steps Индикатор шагов (переключатель steps)
     * @param bool $centerButton Кнопка по центру (у PromoPageCategory её нет)
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты корня
     */
    public static function drawPromoPageMain(
        array              $slides = [],
        string             $className = '',
        string             $label = 'Слайдер',
        bool               $autoplay = true,
        int                $interval = 6000,
        int                $headingLevel = 1,
        string             $prevLabel = 'Назад',
        string             $nextLabel = 'Вперёд',
        string             $slideLabel = '%1$d из %2$d',
        PromoPageMainTheme $theme = PromoPageMainTheme::Light,
        bool               $arrows = true,
        bool               $steps = true,
        bool               $centerButton = true,
        array              $attributes = []
    ): string {
        $slides = array_values(array_filter(
            $slides,
            static fn($slide) => is_array($slide) && (($slide['title'] ?? '') !== '' || ($slide['image'] ?? '') !== '')
        ));
        if (!$slides) {
            return '';
        }

        return static::draw(
            compact(
                'slides',
                'className',
                'label',
                'autoplay',
                'interval',
                'prevLabel',
                'nextLabel',
                'slideLabel',
                'arrows',
                'steps',
                'centerButton',
                'attributes'
            ) + [
                'headingLevel' => min(6, max(1, $headingLevel)),
                'theme' => $theme->value,
            ]
        );
    }
}
