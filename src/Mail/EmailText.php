<?php

namespace Simflex\Core\Mail;

/**
 * Тексты писем: обращение по имени, число со словом, название сайта
 */
final class EmailText
{
    /**
     * «Алексей, спасибо за заказ!»; без имени — «Спасибо за заказ!»
     */
    public static function address(string $name, string $text): string
    {
        $name = trim($name);

        return $name === '' ? mb_ucfirst($text) : "$name, $text";
    }

    /**
     * Число со словом в нужной форме: «1 280 баллов»
     *
     * @param string $one Форма для 1 (балл)
     * @param string $few Форма для 2–4 (балла)
     * @param string $many Форма для 0 и 5–20 (баллов)
     */
    public static function plural(int $number, string $one, string $few, string $many): string
    {
        $tail = abs($number) % 100;
        $last = $tail % 10;
        $word = match (true) {
            $tail >= 11 && $tail <= 14 => $many,
            $last === 1 => $one,
            $last >= 2 && $last <= 4 => $few,
            default => $many,
        };

        return number_format($number, 0, ',', ' ') . ' ' . $word;
    }

    public static function points(int $points): string
    {
        return self::plural($points, 'балл', 'балла', 'баллов');
    }

    /**
     * Название сайта в кавычках для текста письма
     *
     * @param array<string, mixed> $layout Аргументы EmailPartsLayout: siteName заменяет настройку site_name
     * @param string $empty Слово, если названия нет
     */
    public static function siteName(array $layout, string $empty): string
    {
        $name = (string)($layout['siteName'] ?? EmailStyle::getSetting('site_name'));

        return $name === '' ? $empty : "«{$name}»";
    }
}
