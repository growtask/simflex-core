<?php

namespace Simflex\Core\Http;

use Simflex\Core\Helpers\Ip;
use Simflex\Core\Http\Routing\Route;
use Simflex\Core\System\Container;

/**
 * Запрос: параметры GET, POST, cookie, файлы, заголовки и данные сервера. Снимок суперглобальных массивов при
 * создании объекта; код читает запрос только через него (Container::getRequest() или зависимость конструктора),
 * а не через $_GET, $_POST, $_REQUEST, $_SERVER и т.п.
 */
class Request implements \Simflex\Core\System\DI\Service
{
    /** Заголовок, которым доверенный прокси сообщает протокол посетителя (isHttps()) */
    public const FORWARDED_PROTO_HEADER = 'X-Forwarded-Proto';

    protected string $host;
    protected string $requestMethod;
    protected array $headers = [];
    protected array $getParams;
    protected array $postParams;
    protected array $reqParams;
    protected array $cookies;
    protected array $files;
    protected string $requestBody;
    protected string $urlPath;
    protected array $urlParts;
    protected array $serverInfo = [];
    public ?Route $route = null;

    public static function getServiceName(): string
    {
        return 'request';
    }

    /**
     * Конструктор Request.
     */
    public function __construct()
    {
        // кешируем значения
        $this->host = (string)($_SERVER['HTTP_HOST'] ?? '');
        $this->requestMethod = (string)($_SERVER['REQUEST_METHOD'] ?? 'GET');
        $this->getParams = $_GET;
        $this->postParams = $_POST;
        $this->reqParams = $_REQUEST;
        $this->cookies = $_COOKIE;
        $this->files = $_FILES;
        $this->requestBody = (string)file_get_contents('php://input');

        $this->setServer($_SERVER);
    }

    /**
     * Запрос из заданных данных, без суперглобальных массивов: тесты, внутренние запросы.
     * REQUEST - GET и POST вместе, метод - POST, если есть данные POST
     * @param string $uri Адрес: путь и строка запроса; GET по умолчанию - из строки запроса
     * @param array|null $get Параметры GET
     * @param array $server Данные сервера, заголовки - HTTP_*
     */
    public static function create(
        string $uri = '/',
        ?array $get = null,
        array $post = [],
        array $files = [],
        array $cookies = [],
        array $server = [],
    ): static {
        $request = new \ReflectionClass(static::class)->newInstanceWithoutConstructor();
        if ($get === null) {
            parse_str((string)parse_url($uri, PHP_URL_QUERY), $get);
        }
        $request->getParams = $get;
        $request->postParams = $post;
        $request->reqParams = array_merge($get, $post);
        $request->files = $files;
        $request->cookies = $cookies;
        $request->requestBody = '';
        $server += ['REQUEST_URI' => $uri, 'REQUEST_METHOD' => $post ? 'POST' : 'GET', 'HTTP_HOST' => 'localhost'];
        $request->host = (string)$server['HTTP_HOST'];
        $request->requestMethod = (string)$server['REQUEST_METHOD'];
        $request->setServer($server);

        return $request;
    }

    /**
     * Данные сервера: заголовки (HTTP_*) и путь (REQUEST_URI)
     */
    protected function setServer(array $server): void
    {
        $this->serverInfo = $server;
        $this->headers = [];
        foreach ($server as $key => $value) {
            if (str_starts_with($key, 'HTTP_')) {
                // превращаем HTTP_X_X в x-x
                $this->headers[strtolower(str_replace('_', '-', substr($key, 5)))] = $value;
            }
        }

        // разбираем и собираем URL
        $this->setPath(parse_url((string)($server['REQUEST_URI'] ?? '/'), PHP_URL_PATH) ?: '/');
    }

    public function setPath(string $path): void
    {
        $this->urlPath = $path;
        $this->urlParts = array_slice(explode('/', $this->urlPath), 1);
    }

    public function getFullUrl(): string
    {
        return ($this->isHttps() ? 'https://' : 'http://') . $this->host . $this->urlPath;
    }

    /**
     * Возвращает полный путь URL
     */
    public function getPath(): string
    {
        return $this->urlPath;
    }

    /**
     * Возвращает URL, разобранный на части
     */
    public function getUrlParts(): array
    {
        return $this->urlParts;
    }

    /**
     * Возвращает последнюю часть пути URL
     * @return string  Последняя часть пути URL
     */
    public function getUrlLastPart(): string
    {
        return $this->urlParts[count($this->urlParts) - 2] ?? '/';
    }

    /**
     * Проверяет, что запрос - POST
     */
    public function isPost(): bool
    {
        return $this->requestMethod === 'POST';
    }

    /**
     * Проверяет, что тело запроса - JSON (Content-Type application/json, в том числе с charset)
     */
    public function isJson(): bool
    {
        $type = (string)($this->header('Content-Type') ?? $this->server('CONTENT_TYPE', ''));

        return stripos($type, 'application/json') !== false;
    }

    /**
     * Проверяет, что запрос - AJAX
     */
    public function isAjax(): bool
    {
        return $this->header('X-Requested-With') === 'XMLHttpRequest';
    }

    public function getRequestMethod(): string
    {
        return $this->requestMethod;
    }

    /**
     * Параметры GET
     */
    public function get(int|string|null $k = null, mixed $default = null): mixed
    {
        return $k === null ? $this->getParams : ($this->getParams[$k] ?? $default);
    }

    /**
     * Параметры POST
     */
    public function post(int|string|null $k = null, mixed $default = null): mixed
    {
        return $k === null ? $this->postParams : ($this->postParams[$k] ?? $default);
    }

    /**
     * Параметры REQUEST
     */
    public function request(int|string|null $k = null, mixed $default = null): mixed
    {
        return $k === null ? $this->reqParams : ($this->reqParams[$k] ?? $default);
    }

    /**
     * Входящие cookies
     */
    public function cookie(int|string|null $k = null, mixed $default = null): mixed
    {
        return $k === null ? $this->cookies : ($this->cookies[$k] ?? $default);
    }

    /**
     * Входящие файлы
     */
    public function file(int|string|null $k = null): mixed
    {
        return $k === null ? $this->files : ($this->files[$k] ?? null);
    }

    /**
     * Входящие заголовки
     */
    public function header(?string $k = null): mixed
    {
        return $k ? ($this->headers[strtolower($k)] ?? null) : $this->headers;
    }

    /**
     * Запрос открыт по HTTPS: так говорит сам веб-сервер (HTTPS — не пусто, не 0 и не off) или доверенный прокси,
     * который снимает HTTPS (isFromTrustedProxy()), — последнее значение X-Forwarded-Proto равно https: его
     * выставил ближайший прокси, начало списка мог прислать браузер. От остальных адресов заголовок не читается,
     * другие заголовки прокси (X-Forwarded-Ssl, X-Forwarded-Port, Front-End-Https) — никогда. Заголовок может
     * только добавить HTTPS, признак веб-сервера он не отменяет. Считается при каждом вызове, без кэша
     */
    public function isHttps(): bool
    {
        $https = strtolower(trim((string)$this->server('HTTPS', '')));
        if ($https !== '' && $https !== '0' && $https !== 'off') {
            return true;
        }
        $proto = $this->header(self::FORWARDED_PROTO_HEADER);
        if (!is_string($proto) || !$this->isFromTrustedProxy()) {
            return false;
        }
        $protos = explode(',', $proto);

        return strtolower(trim(end($protos))) === 'https';
    }

    /**
     * Запрос пришёл от доверенного прокси: REMOTE_ADDR входит в ConfigBase::$trustedProxies. Пустой список
     * или нет конфигурации — доверенных нет
     */
    public function isFromTrustedProxy(): bool
    {
        $remote = trim((string)$this->server('REMOTE_ADDR', ''));
        $proxies = Container::get('config')?->trustedProxies ?? [];

        return is_array($proxies) && Ip::isInRanges($remote, $proxies);
    }

    public function getHost(): string
    {
        return $this->host;
    }

    public function getServerInfo(): array
    {
        return $this->serverInfo;
    }

    /**
     * Данные сервера ($_SERVER на момент создания запроса), например server('REMOTE_ADDR')
     */
    public function server(?string $k = null, mixed $default = null): mixed
    {
        return $k === null ? $this->serverInfo : ($this->serverInfo[$k] ?? $default);
    }

    /**
     * Адрес запроса: путь и строка запроса, например /catalog/?page=2
     */
    public function getUri(): string
    {
        return (string)$this->server('REQUEST_URI', $this->urlPath);
    }

    /**
     * IP посетителя. Запрос пришёл от доверенного прокси (REMOTE_ADDR в ConfigBase::$trustedProxies) — последний
     * адрес X-Forwarded-For: его дописал сам прокси, а начало списка браузер может подменить. Иначе, а также если
     * заголовка нет или последний адрес неверный, — REMOTE_ADDR
     */
    public function getIp(): string
    {
        $remote = trim((string)$this->server('REMOTE_ADDR', ''));
        if (!$this->isFromTrustedProxy()) {
            return $remote;
        }
        $forwarded = explode(',', (string)$this->header('X-Forwarded-For'));
        $last = trim((string)end($forwarded));

        return filter_var($last, FILTER_VALIDATE_IP) !== false ? $last : $remote;
    }

    public function getUserAgent(): string
    {
        return (string)$this->header('User-Agent');
    }

    public function getBody(): string
    {
        return $this->requestBody;
    }

    /**
     * Собирает строку запроса из текущих GET-параметров.
     * @param array $extra Дополнительные параметры
     * @param array $ignore Ключи, которые нужно пропустить
     * @return string Строка запроса
     */
    public function buildQuery(array $extra = [], array $ignore = []): string
    {
        $get = [];
        foreach ($this->getParams as $key => $value) {
            if (!in_array($key, $ignore)) {
                $get[$key] = $value;
            }
        }

        foreach ($extra as $key => $value) {
            $get[$key] = $value;
        }

        return http_build_query($get);
    }
}
