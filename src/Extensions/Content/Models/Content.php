<?php

namespace Simflex\Core\Extensions\Content\Models;

use Simflex\Core\DB\AQ;
use Simflex\Core\Extensions\Content\ContentTemplates;
use Simflex\Core\System\Buffer;
use Simflex\Core\System\ModelBase;

/**
 * @property int $content_id
 * @property int $pid
 * @property bool $active
 * @property string $date
 * @property string $title
 * @property string $alias
 * @property string $path
 * @property string $short
 * @property string $text
 * @property string $params
 * @property string $file
 * @property string $photo
 * @property string|null $template Ключ шаблона страницы, см. \Simflex\Core\Extensions\Content\ContentTemplates
 * @property int $npp
 */
class Content extends ModelBase
{
    protected static string $table = 'content';
    protected static string $primaryKeyName = 'content_id';

    /**
     * Есть ли страница на сайте: страницы на тестовых данных видны только в режиме разработки
     */
    public function isVisible(): bool
    {
        return !in_array((string)$this['template'], ContentTemplates::getHidden(), true);
    }

    /**
     * Добавляет в запрос страниц условие: только те, что есть на сайте, см. isVisible()
     */
    public static function onlyVisible(AQ $query): AQ
    {
        if ($hidden = array_values(ContentTemplates::getHidden())) {
            $names = array_map(static fn(int $i): string => "hidden_$i", array_keys($hidden));
            $query->andWhere('(template IS NULL OR template NOT IN (:' . implode(', :', $names) . '))')
                ->bind(array_combine($names, $hidden));
        }

        return $query;
    }

    /**
     * Пути страниц, которых сейчас нет на сайте: ссылки на них не выводятся
     *
     * @return list<string>
     */
    public static function getHiddenPaths(): array
    {
        $hidden = ContentTemplates::getHidden();

        return $hidden ? array_column(static::findAdv()->asArray()->select(['path'])->where(['template' => $hidden])->all(), 'path') : [];
    }

    public function loadFrom(string $path): ?Content
    {
        return Buffer::getOrSet('content.' . $path, function () use ($path) {
            if ($nc = self::findOne(['path' => $path, 'active' => 1])) {
                $nc['params'] = unserialize($nc['params']);
            }

            return $nc ?? null;
        });
    }

    public function loadParent(): ?Content
    {
        $pid = $this['pid'];
        return Buffer::getOrSet('content.parent.' . $pid, function () use ($pid) {
            if ($nc = self::findOne(['content_id' => $this['pid'], 'active' => 1])) {
                $nc['params'] = unserialize($nc['params']);
            }

            return $nc ?? null;
        });
    }

    public function getTable(string $param, string $path = ''): array
    {
        $params = $path ? $this->loadFrom($path)['params'] : $this['params'];
        return json_decode($params[$param] ?? '{"v":[]}', true)['v'];
    }
}
