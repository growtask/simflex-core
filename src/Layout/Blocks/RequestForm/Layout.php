<?php

namespace Simflex\Core\Layout\Blocks\RequestForm;

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\Layout as Callback;
use Simflex\Core\Layout\LayoutBlock;

/**
 * Секция «Связаться с нами» (Figma: Template, r-form): заголовок, текст и форма заявки, рядом картинка. Успех и ошибка
 * отправки - в окне (mf-callback-return-s, mf-callback-return-e).
 */
class Layout extends LayoutBlock
{
    /**
     * @param string $title Заголовок; пустой не выводится
     * @param string $text Текст под заголовком; пустой не выводится
     * @param string $image Адрес картинки; без неё форма занимает всю ширину
     * @param array<string,string> $hidden Скрытые поля заявки: название услуги, товара
     * @param string $captcha HTML виджета капчи
     * @param string $className Дополнительные CSS-классы секции
     * @param array<string,mixed> $attributes Дополнительные HTML-атрибуты секции
     */
    public static function drawRequestForm(
        string $title = '',
        string $text = '',
        string $image = '',
        array  $hidden = [],
        string $captcha = '',
        string $className = '',
        array  $attributes = []
    ): string {
        $form = Callback::drawBaseFormCallback(captcha: $captcha, hidden: $hidden, resultModal: true);

        return static::draw(compact('title', 'text', 'image', 'form', 'className', 'attributes'));
    }

    protected static function getFieldSchema(): array
    {
        return [
            'group' => 'Связаться с нами',
            'prefix' => 'request_form',
            'items' => [
                ['id' => 'title', 'name' => 'Заголовок', 'type' => static::FIELD_STRING],
                ['id' => 'text', 'name' => 'Текст', 'type' => static::FIELD_TEXT],
                ['id' => 'image', 'name' => 'Картинка (адрес)', 'type' => static::FIELD_STRING],
            ],
        ];
    }
}
