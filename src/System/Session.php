<?php

namespace Simflex\Core\System;

class Session
{
    /** SameSite cookie сессии: не уходит с запросами с чужих сайтов, кроме переходов по ссылке */
    public const COOKIE_SAME_SITE = 'Lax';

    private static array $data = [];
    private static bool $init = false;

    private static function ensureStarted(): void
    {
        if (session_status() !== PHP_SESSION_ACTIVE) {
            static::setCookieParams();
            session_start();
        }
    }

    /**
     * Параметры cookie сессии для текущего запроса: HttpOnly, SameSite=Lax, на HTTPS (в том числе за доверенным
     * прокси, Request::isHttps()) — Secure. Срок, путь и домен — из настроек PHP
     *
     * @return array{lifetime: int, path: string, domain: string, secure: bool, httponly: bool, samesite: string}
     */
    public static function getCookieParams(): array
    {
        return [
            'secure' => (bool)Container::getRequest()?->isHttps(),
            'httponly' => true,
            'samesite' => self::COOKIE_SAME_SITE,
        ] + session_get_cookie_params();
    }

    /**
     * Флаги cookie сессии до её начала (getCookieParams()). После отправки заголовков их не задать — пропускается
     * (консоль, тесты)
     */
    private static function setCookieParams(): void
    {
        if (session_status() === PHP_SESSION_NONE && !headers_sent()) {
            session_set_cookie_params(static::getCookieParams());
        }
    }

    /**
     * Новый идентификатор сессии после успешного входа или выхода.
     */
    public static function regenerateId(): bool
    {
        static::ensureStarted();
        $regenerated = session_regenerate_id(true);
        session_write_close();
        return $regenerated;
    }

    public static function get(string $key): mixed
    {
        if (!static::$init) {
            static::ensureStarted();
            static::$data = $_SESSION;
            session_write_close();
            static::$init = true;
        }

        return static::$data[$key] ?? null;
    }

    public static function getAll(): array
    {
        if (!static::$init) {
            static::ensureStarted();
            static::$data = $_SESSION;
            session_write_close();
            static::$init = true;
        }

        return static::$data;
    }

    public static function set(string $key, mixed $value): void
    {
        static::ensureStarted();
        if (!static::$init) {
            static::$data = $_SESSION;
            static::$init = true;
        }

        $_SESSION[$key] = static::$data[$key] = $value;
        session_write_close();
    }
}
