<?php

namespace Simflex\Core\Extensions\Content;

use Simflex\Core\Layout\TestData;
use Simflex\Core\System\Container;
use Simflex\Core\System\ExtensionConfig;

/**
 * Шаблоны страниц, объявленные в коде: ключ => ContentTemplate. Собираются из templates.php ядра, расширений
 * (ExtensionConfig::getContentTemplates()) и provider/templates.php сайта; при совпадении ключа побеждает последний.
 * Страница (content.template) ссылается на свой шаблон по ключу
 */
class ContentTemplates
{
    /** Файл шаблона для страницы без шаблона или с неизвестным шаблоном */
    public const DEFAULT_FILE = 'default.tpl';

    /** @var array<string, ContentTemplate>|null */
    protected static ?array $templates = null;

    /**
     * @return array<string, ContentTemplate> ключ => шаблон
     */
    public static function all(): array
    {
        if (static::$templates === null) {
            $templates = static::filter(require __DIR__ . '/templates.php');
            foreach (ExtensionConfig::getAll() as $extension) {
                $templates = array_replace($templates, static::filter($extension->getContentTemplates()));
            }
            // блоки, которые расширения добавляют в чужие шаблоны (ecom - отзывы в карточку товара catalog)
            foreach (ExtensionConfig::getAll() as $extension) {
                foreach ($extension->getContentTemplateBlocks() as $key => $blocks) {
                    if (isset($templates[$key])) {
                        $templates[$key] = $templates[$key]->withBlocks($blocks);
                    }
                }
            }

            $file = Container::getPaths()->getRoot('provider/templates.php');
            static::$templates = array_replace($templates, static::filter(is_file($file) ? require $file : []));
        }

        return static::$templates;
    }

    /**
     * @return array<string, ContentTemplate> Только верные объявления: строковый ключ и ContentTemplate
     */
    protected static function filter(mixed $templates): array
    {
        return array_filter(
            is_array($templates) ? $templates : [],
            static fn($template, $key): bool => is_string($key) && $template instanceof ContentTemplate,
            ARRAY_FILTER_USE_BOTH
        );
    }

    public static function get(?string $key): ?ContentTemplate
    {
        return $key === null ? null : static::all()[$key] ?? null;
    }

    public static function file(?string $key): string
    {
        return static::get($key)?->file ?? static::DEFAULT_FILE;
    }

    /**
     * @return list<string> Ключи шаблонов, страниц которых сейчас нет на сайте: тестовые данные вне режима разработки
     */
    public static function getHidden(): array
    {
        return TestData::isVisible()
            ? []
            : array_keys(array_filter(static::all(), static fn(ContentTemplate $template) => $template->isTestData));
    }

    public static function reset(): void
    {
        static::$templates = null;
    }
}
