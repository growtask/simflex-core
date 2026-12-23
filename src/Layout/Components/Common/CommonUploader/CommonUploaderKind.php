<?php

namespace Simflex\Core\Layout\Components\Common\CommonUploader;

/**
 * Что загружается: картинка (превью в строке файла) или любой файл (иконка и имя)
 */
enum CommonUploaderKind: string
{
    case Image = 'image';
    case File = 'file';
}
