<?php

namespace Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult;

/**
 * Результат отправки формы (Figma: Form/result, style)
 */
enum BaseFormResultStyle: string
{
    case Success = 'success';
    case Error = 'error';
}
