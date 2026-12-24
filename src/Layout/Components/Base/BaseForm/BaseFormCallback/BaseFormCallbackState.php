<?php

namespace Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback;

/**
 * Состояние формы (Figma: Form/callback, state)
 */
enum BaseFormCallbackState: string
{
    case Default = 'default';
    /** Поля с ошибками из $errors помечены */
    case Error = 'error';
    /** Кнопка отправки в состоянии load, поля недоступны */
    case Sending = 'sending';
}
