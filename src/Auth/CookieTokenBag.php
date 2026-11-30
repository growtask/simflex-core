<?php

namespace Simflex\Core\Auth;

use Simflex\Core\System\Container;
use Simflex\Core\System\Location;
use Simflex\Core\Http\Cookie\CookieBag;
use Simflex\Core\Http\Cookie\CookieItem;

/**
 * Cookie «Запомнить меня»: открытый токен входа (в user_auth — его SHA-256). Недоступна скриптам страницы
 * (HttpOnly), не уходит с запросами с чужих сайтов, кроме переходов по ссылке (SameSite=Lax), на HTTPS — только
 * по HTTPS (Secure)
 */
class CookieTokenBag extends CookieBag
{
    public const COOKIE_NAME = 'sft';
    public const SAME_SITE = 'Lax';

    public static function defaultPrefix(): string
    {
        return Container::getLocation() === Location::Site ? 's' : 'a';
    }

    public function __construct(string $prefix)
    {
        parent::__construct($prefix);
        $isHttps = (bool)Container::getRequest()?->isHttps();
        $this->cookies['token'] = (new CookieItem($this->prefix . self::COOKIE_NAME))
            ->setFlags($isHttps, true, self::SAME_SITE);
    }

    public function get(): ?string
    {
        return $this->cookies['token']->getValue();
    }

    public function set(string $token, \DateTime $expires): void
    {
        $this->cookies['token']->setValue($token)->setExpires($expires)->save();
    }

    public function delete(): void
    {
        $this->set('', new \DateTime('-1 hour'));
    }
}
