<?php

namespace Simflex\Core\Layout\Components\Email\EmailFeedback\EmailFeedbackMain;

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsWelcome\Layout as EmailPartsWelcome;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Mail\EmailText;

/**
 * Письма об отзывах и вопросах (Figma: E-mail/feedback): магазин ответил, отзыв опубликован или отклонён
 */
class Layout extends LayoutBase
{
    /**
     * @param string $href Адрес кнопки: ответ на странице товара, отзыв, форма правки отзыва
     * @param string $name Имя покупателя
     * @param string $productName Товар, о котором спросили
     * @param int $points Баллы за отзыв; 0 — без упоминания
     * @param string $reason Почему отзыв отклонён, без точки: «в нём ссылка на другой сайт»
     * @param array<string, mixed> $layout Аргументы EmailPartsLayout (шапка, подвал); без них — настройки сайта
     */
    public static function drawEmailFeedbackMain(
        EmailFeedbackMainType $type,
        string                $href,
        string                $name = '',
        string                $productName = '',
        int                   $points = 0,
        string                $reason = '',
        array                 $layout = [],
    ): string {
        [$title, $text, $note, $buttonText] = match ($type) {
            EmailFeedbackMainType::QuestionAnswered => [
                'Магазин ответил на ваш вопрос',
                'На ваш вопрос ' . ($productName === '' ? '' : "о товаре «{$productName}» ") . 'есть ответ.',
                'Задать ещё вопрос можно на странице товара.',
                'Читать ответ',
            ],
            EmailFeedbackMainType::ReviewPublished => [
                'Ваш отзыв опубликован',
                'Спасибо' . ($name === '' ? '' : ", $name") . '! Ваш отзыв виден другим покупателям.'
                    . ($points > 0 ? ' ' . EmailText::points($points) . ' на вашем счёте.' : ''),
                '',
                'Смотреть отзыв',
            ],
            EmailFeedbackMainType::ReviewRejected => [
                'Отзыв не опубликован',
                'Отзыв не прошёл модерацию' . ($reason === '' ? '' : ": $reason") . '. Исправьте и отправьте снова.',
                'Правила модерации — в разделе информации.',
                'Изменить отзыв',
            ],
        };

        return static::draw([
            'content' => EmailPartsWelcome::drawEmailPartsWelcome($title, $text, [], $note, $buttonText, $href),
            'layout' => $layout + ['title' => $title, 'preheader' => $text],
        ]);
    }
}
