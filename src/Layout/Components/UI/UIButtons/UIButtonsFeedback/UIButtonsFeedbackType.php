<?php

namespace Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsFeedback;

/** Что оценивает кнопка: Like — «нравится», Dislike — «не нравится» (иконка спрайта с тем же именем) */
enum UIButtonsFeedbackType: string
{
    case Like = 'like';
    case Dislike = 'dislike';
}
