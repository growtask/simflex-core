<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain;

/** Результат действия на кнопке (Figma Buttons/states); недоступная кнопка задаётся параметром `disabled` */
enum UIButtonsMainState: string
{
    /** Обычная кнопка */
    case Default = 'default';
    /** Действие выполнено */
    case Success = 'success';
    /** Действие не удалось */
    case Error = 'error';
}
