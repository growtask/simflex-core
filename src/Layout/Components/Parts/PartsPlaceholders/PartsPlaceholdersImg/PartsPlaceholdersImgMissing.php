<?php

namespace Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersImg;

/** Что выводить, если файла картинки нет */
enum PartsPlaceholdersImgMissing: string
{
    /** Картинка-заглушка темы (images/placeholders/fallback-img.webp) */
    case Placeholder = 'placeholder';
    /** Ничего: компонент возвращает пустую строку */
    case Hide = 'hide';
}
