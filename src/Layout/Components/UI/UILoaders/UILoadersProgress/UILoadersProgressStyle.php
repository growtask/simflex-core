<?php

namespace Simflex\Core\Layout\Components\UI\UILoaders\UILoadersProgress;

/** Цвет заполнения: основной, успех, ошибка */
enum UILoadersProgressStyle: string
{
    case Primary = 'primary';
    case Success = 'success';
    case Error = 'error';
}
