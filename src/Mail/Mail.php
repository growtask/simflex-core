<?php

namespace Simflex\Core\Mail;

use Simflex\Core\Http\View;

/**
 * Письмо.
 */
class Mail
{
    /**
     * @var string Тема
     */
    public string $subject = '';

    /**
     * @var string Тело (может содержать HTML)
     */
    public string $body = '';

    /**
     * @var string Альтернативное тело (только текст)
     */
    public string $altBody = '';

    /**
     * @var string Адрес получателя
     */
    public string $to = '';

    /**
     * @var string Адрес Reply-To
     */
    public string $replyTo = '';

    /**
     * @var array Дополнительные получатели
     */
    public array $cc = [];

    /**
     * @var array Дополнительные скрытые получатели
     */
    public array $bcc = [];

    /**
     * @var array Вложения
     */
    public array $attachments = [];

    /**
     * Рендерит шаблон и задает тело и альтернативное тело.
     * @param string $templatePath Путь к файлу шаблона
     * @param array $data Дополнительные произвольные данные
     * @param bool $strip Вырезать ли теги из тела
     */
    public function setBodyFromTemplate(string $templatePath, array $data = [], bool $strip = true): void
    {
        $this->body = View::render($templatePath, ['data' => $data], $this);

        if ($strip) {
            $this->altBody = static::toText($this->body);
        } else {
            $this->altBody = $this->body;
        }
    }

    /**
     * Текстовая версия HTML-письма: абзацы, заголовки, строки таблиц и переносы - переводы строк, ячейки - через пробел,
     * у ссылок остаётся адрес, у картинок - alt. Стили, скрипты, заголовок документа и части между
     * EmailStyle::TEXT_SKIP_START и TEXT_SKIP_END не выводятся
     */
    public static function toText(string $html): string
    {
        $skip = preg_quote(EmailStyle::TEXT_SKIP_START, '#') . '.*?' . preg_quote(EmailStyle::TEXT_SKIP_END, '#');
        $text = (string)preg_replace(['#' . $skip . '#s', '#<(head|style|script|title)\b.*?</\1>#is', '#<!--.*?-->#s'], '', $html);
        // переводы строк исходника ничего не значат, строки письма задают теги
        $text = (string)preg_replace('#\s+#u', ' ', $text);
        $text = (string)preg_replace_callback(
            '#<a\b[^>]*\bhref="([^"]*)"[^>]*>(.*?)</a>#is',
            static function (array $match): string {
                $label = trim(strip_tags((string)preg_replace('#<img\b[^>]*\balt="([^"]*)"[^>]*>#i', '$1', $match[2])));
                $isAddress = $match[1] === $label || preg_match('#^(mailto:|tel:|\#|$)#i', $match[1]);

                return $isAddress ? $label : trim($label . ' ' . $match[1]);
            },
            $text
        );
        $text = (string)preg_replace('#<img\b[^>]*\balt="([^"]+)"[^>]*>#i', '$1 ', $text);
        $text = (string)preg_replace(['#</(p|div|h[1-6]|li|tr|table)>#i', '#<br\s*/?>#i'], "\n", $text);
        $text = (string)preg_replace('#</t[dh]>#i', ' ', $text);
        $text = html_entity_decode(strip_tags($text), ENT_QUOTES | ENT_HTML5, 'UTF-8');
        // пустые строки и пробелы от вложенных таблиц
        $lines = array_filter(array_map(
            static fn(string $line): string => trim((string)preg_replace('#[\s\x{00a0}]+#u', ' ', $line)),
            explode("\n", $text)
        ), static fn(string $line): bool => $line !== '');

        return implode("\n", $lines);
    }
}
