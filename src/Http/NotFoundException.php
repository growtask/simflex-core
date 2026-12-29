<?php

namespace Simflex\Core\Http;

/**
 * Страницы по адресу запроса нет: бросает Response::notFound(), перехватывает Page сайта
 */
class NotFoundException extends \RuntimeException
{
}
