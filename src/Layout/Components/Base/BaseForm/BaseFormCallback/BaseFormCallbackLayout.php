<?php

namespace Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback;

/**
 * Раскладка формы (Figma: Form/callback, layout)
 */
enum BaseFormCallbackLayout: string
{
    /** Для страницы: имя и телефон в одной строке */
    case Grid = 'grid';
    /** Для модального окна и mobile: одна колонка */
    case Stack = 'stack';
}
