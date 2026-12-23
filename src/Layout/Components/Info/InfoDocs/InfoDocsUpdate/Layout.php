<?php

namespace Simflex\Core\Layout\Components\Info\InfoDocs\InfoDocsUpdate;

use Simflex\Core\Layout\LayoutBase;

/**
 * Уведомление о новой версии документа (Figma: Docs/update): Feedback/notice с кнопками «Что изменилось» и «Принять»
 * и крестиком. Показ и запоминание — на стороне сайта: «Принять» посылает событие info:update-accept и убирает блок,
 * крестик только убирает; чтобы скрытие запомнилось, передайте data-sf-notice-dismiss и data-sf-notice-key
 * в $attributes (скрипт уведомления ядра).
 *
 * Классы-связи с Figma: .info-update (поверх .notice), __changes, __accept.
 */
class Layout extends LayoutBase
{
    /**
     * @param string $title Заголовок; пустой — блок не выводится
     * @param string $text Строка под заголовком
     * @param string $changesLink Адрес списка изменений; без него кнопки «Что изменилось» нет
     * @param array<string,string> $attributes Атрибуты блока
     */
    public static function drawInfoDocsUpdate(
        string              $title,
        string              $text = '',
        string              $changesLink = '',
        string              $changesText = 'Что изменилось',
        string              $acceptText = 'Принять',
        InfoDocsUpdateTheme $theme = InfoDocsUpdateTheme::Light,
        string              $className = '',
        array               $attributes = [],
    ): string {
        if (trim($title) === '') {
            return '';
        }

        return static::draw(compact('title', 'text', 'changesLink', 'changesText', 'acceptText', 'className', 'attributes') + [
            'theme' => $theme->value,
        ]);
    }
}
