<?php

namespace Simflex\Core\Http\Cookie;

class CookieItem
{
    /** Значения SameSite, которые понимают браузеры */
    public const SAME_SITE_VALUES = ['Lax', 'Strict', 'None'];

    protected string $key;
    protected ?string $value;
    protected ?\DateTime $expires;
    /** Только по HTTPS */
    protected bool $isSecure = false;
    /** Недоступна скриптам страницы (document.cookie) */
    protected bool $isHttpOnly = false;
    /** SameSite: Lax, Strict, None; null — не задаётся (браузер считает Lax) */
    protected ?string $sameSite = null;

    public function __construct(string $key, ?string $value = null, ?\DateTime $expires = null)
    {
        $this->key = $key;
        $this->value = $value ?? $_COOKIE[$key] ?? null;
        $this->expires = $expires;
    }

    public function save(): void
    {
        if (headers_sent()) {
            throw new \Exception('Cannot modify header information - headers already sent');
        }
        $_COOKIE[$this->key] = $this->value;
        setcookie($this->key, (string)$this->value, $this->getOptions());
    }

    /**
     * Параметры setcookie(): срок, путь «/» и флаги
     *
     * @return array{expires: int, path: string, secure: bool, httponly: bool, samesite?: string}
     */
    public function getOptions(): array
    {
        $options = [
            'expires' => $this->expires ? $this->expires->getTimestamp() : 0,
            'path' => '/',
            'secure' => $this->isSecure,
            'httponly' => $this->isHttpOnly,
        ];
        if ($this->sameSite !== null) {
            $options['samesite'] = $this->sameSite;
        }

        return $options;
    }

    public function setExpires(\DateTime $expires): static
    {
        $this->expires = $expires;
        return $this;
    }

    public function getValue(): ?string
    {
        return $this->value;
    }

    public function setValue(string $value): static
    {
        $this->value = $value;
        return $this;
    }

    /**
     * Флаги cookie: $isSecure — только по HTTPS, $isHttpOnly — недоступна скриптам страницы, $sameSite — Lax,
     * Strict, None или null (не задаётся). По умолчанию флагов нет
     */
    public function setFlags(bool $isSecure, bool $isHttpOnly, ?string $sameSite = null): static
    {
        if ($sameSite !== null && !in_array($sameSite, self::SAME_SITE_VALUES, true)) {
            throw new \InvalidArgumentException("CookieItem: SameSite must be Lax, Strict or None, got $sameSite");
        }
        $this->isSecure = $isSecure;
        $this->isHttpOnly = $isHttpOnly;
        $this->sameSite = $sameSite;
        return $this;
    }
}
