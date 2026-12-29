<?php

namespace Simflex\Core\Layout\Blocks\MailingForm;

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormMailing\Layout as Mailing;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Рассылка» (Figma: Template, mailing): заголовок, текст и форма подписки. Успех - в окне (mf-mailing-return-s).
 *
 * Приёма подписок в ядре нет, поэтому секция на тестовых данных: форма без адреса отправки только показывает окно успеха.
 */
class Layout extends LayoutBlock
{
    protected const bool TEST_DATA = true;

    /**
     * @param string $title Заголовок; пустой не выводится
     * @param string $text Текст под заголовком; пустой не выводится
     * @param string $action Адрес приёма подписки
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     */
    public static function drawMailingForm(
        string $title = '',
        string $text = '',
        string $action = '',
        string $className = '',
        array  $attributes = []
    ): string {
        $form = Mailing::drawBaseFormMailing(action: $action, resultModal: true);

        return static::draw(compact('title', 'text', 'form', 'className', 'attributes'));
    }

    protected static function getFieldSchema(): array
    {
        return [
            'group' => 'Рассылка',
            'prefix' => 'mailing_form',
            'items' => [
                [
                    'id' => 'title',
                    'name' => 'Заголовок',
                    'type' => static::FIELD_STRING,
                    'default' => 'Узнавайте о скидках первыми!',
                ],
                [
                    'id' => 'text',
                    'name' => 'Текст',
                    'type' => static::FIELD_TEXT,
                    'default' => 'Подпишитесь на рассылку ради эксклюзивных предложений',
                ],
            ],
        ];
    }
}
