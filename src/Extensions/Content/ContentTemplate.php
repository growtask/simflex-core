<?php

namespace Simflex\Core\Extensions\Content;

/**
 * Шаблон страницы, объявленный в коде сайта, расширения или ядра, см. ContentTemplates
 */
readonly class ContentTemplate
{
    /**
     * @param string $name Название в админке
     * @param string $file Файл шаблона относительно Extensions/Content/tpl, например 'index.tpl' или 'news/item.tpl'.
     *        Страницам, которые рисует свой компонент (/catalog, /cart), не нужен
     * @param ContentTemplateBlock[] $params Дополнительные поля формы страницы. Их значения хранятся в content.params
     *        по имени поля, например $content->params['meta_title']
     * @param bool $isTestData Страница целиком на тестовых данных: вне режима разработки её нет - ответ 404, нет в меню,
     *        крошках и списках страниц
     */
    public function __construct(
        public string $name,
        public string $file = ContentTemplates::DEFAULT_FILE,
        public array $params = [],
        public bool $isTestData = false,
    ) {
    }

    /**
     * @param ContentTemplateBlock[] $blocks
     * @return self Такой же шаблон с добавленными в конец блоками полей
     */
    public function withBlocks(array $blocks): self
    {
        return new self($this->name, $this->file, [...$this->params, ...$blocks], $this->isTestData);
    }
}
