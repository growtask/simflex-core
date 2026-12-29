<?php

namespace Simflex\Core\Extensions\Content;

use Simflex\Core\Admin\Fields\FieldString;
use Simflex\Core\Admin\Fields\FieldText;
use Simflex\Core\Admin\Table\FieldDefinition;

/**
 * Блок полей шаблона страницы в форме страницы. Блок только группирует их на экране:
 * значения хранятся в content.params по имени поля, а не по блоку
 */
readonly class ContentTemplateBlock
{
    /**
     * @param string $label Заголовок блока
     * @param FieldDefinition[] $fields
     * @param string $pos Колонка формы: left|right
     * @param string $tab Вкладка формы (как FieldDefinition::$tab)
     * @param bool $isTestData Секция на тестовых данных: у заголовка блока надпись «Тестовые данные»
     */
    public function __construct(
        public string $label,
        public array $fields,
        public string $pos = 'left',
        public string $tab = '',
        public bool $isTestData = false,
    ) {
    }

    /**
     * Блок «Мета» в правой колонке: заголовок окна, ключевые слова и описание. Страница применяет их через
     * Content::setPageSeo()
     */
    public static function meta(): self
    {
        return new self('Мета', [
            new FieldDefinition(name: 'meta_title', class: FieldString::class, label: 'Заголовок'),
            new FieldDefinition(name: 'meta_kw', class: FieldText::class, label: 'Ключевые слова'),
            new FieldDefinition(name: 'meta_de', class: FieldText::class, label: 'Описание'),
        ], pos: 'right');
    }
}
