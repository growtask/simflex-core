<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsFooter;

use Simflex\Core\Layout\Components\Common\CommonFooter\Layout as CommonFooter;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Logger\Log;
use Simflex\Core\Mail\EmailStyle;

/**
 * Подвал письма (Figma: E-mail/footer): телефон, почта, соцсети и две колонки ссылок. На телефоне ссылки уходят под
 * контакты. Значения null берутся из настроек сайта, как в подвале сайта: phone, email, vk, tg, whats_app, max, ссылки —
 * из меню подвала (не больше MAX_LINKS). Подвал без данных не выводится
 */
class Layout extends LayoutBase
{
    /** Столько ссылок помещается в две колонки по три */
    public const int MAX_LINKS = 6;

    /** Настройка сайта => соцсеть (картинка Mail/images/social-<имя>.png) */
    private const array SOCIAL_SETTINGS = ['tg' => 'telegram', 'vk' => 'vkontakte', 'whats_app' => 'whatsapp', 'max' => 'max'];

    private const array SOCIAL_TITLES = [
        'telegram' => 'Telegram',
        'vkontakte' => 'ВКонтакте',
        'whatsapp' => 'WhatsApp',
        'max' => 'MAX',
    ];

    /**
     * @param array<string, string>|null $socials Соцсети: telegram, vkontakte, whatsapp, max => адрес; другие и пустые
     *        не выводятся
     * @param list<array{text: string, href: string}>|null $links Ссылки: сначала первая колонка, потом вторая
     */
    public static function drawEmailPartsFooter(
        ?string $phone = null,
        ?string $email = null,
        ?array  $socials = null,
        ?array  $links = null,
    ): string {
        $phone ??= EmailStyle::getSetting('phone');
        $email ??= EmailStyle::getSetting('email');
        $links = array_slice($links ?? static::getMenuLinks(), 0, self::MAX_LINKS);
        $socials ??= array_combine(
            self::SOCIAL_SETTINGS,
            array_map(EmailStyle::getSetting(...), array_keys(self::SOCIAL_SETTINGS))
        );
        $networks = [];
        foreach (array_intersect_key($socials, self::SOCIAL_TITLES) as $network => $href) {
            if ($href !== '') {
                $networks[] = [
                    'title' => self::SOCIAL_TITLES[$network],
                    'href' => $href,
                    'src' => EmailStyle::getImage('social-' . $network),
                ];
            }
        }
        if ($phone === '' && $email === '' && !$networks && !$links) {
            return '';
        }

        return static::draw([
            'phone' => $phone,
            'email' => $email,
            'networks' => $networks,
            'columns' => $links ? array_chunk($links, (int)ceil(count($links) / 2)) : [],
        ]);
    }

    /**
     * Ссылки меню подвала сайта. Письмо уходит и тогда, когда меню прочитать не удалось: ошибка пишется в лог
     *
     * @return list<array{text: string, href: string}>
     */
    protected static function getMenuLinks(): array
    {
        try {
            $links = array_merge(...array_column(CommonFooter::getMenuColumns(''), 'links'));
        } catch (\Throwable $exception) {
            Log::error('email footer menu was not read: {error}', ['error' => $exception->getMessage()]);
            return [];
        }

        return array_map(
            static fn(array $link): array => ['text' => $link['text'], 'href' => $link['href']],
            array_values($links)
        );
    }
}
