<?php

namespace Simflex\Core\Extensions\Breadcrumbs;

use Simflex\Core\System\ModuleBase;
use Simflex\Core\Http\Menu;

class Breadcrumbs extends ModuleBase
{
    protected static array $arr = [];
    protected array $crumbs = [];
    protected static array $skip = [];

    /**
     * Путь к текущей странице: «Главная», пункты меню, затем добавленные через add()
     *
     * @return list<array{name: string, link: string}> от главной к текущей странице
     */
    public static function getTrail(): array
    {
        $arr = [];
        $menu = Menu::getById();
        $id = Menu::getCurrent()['menu_id'] ?? 0;
        $is_main = false;
        while (isset($menu[$id])) {
            $arr[md5($menu[$id]['link'])] = ['name' => $menu[$id]['name'], 'link' => $menu[$id]['link']];
            if ($menu[$id]['link'] === '/') {
                $is_main = true;
            }
            $id = $menu[$id]['menu_pid'];
        }
        if (!$is_main) {
            $arr[md5('/')] = ['name' => 'Главная', 'link' => '/'];
        }

        return array_values(array_diff_key(array_merge(array_reverse($arr), self::$arr), array_flip(self::$skip)));
    }

    /** Адрес раздела, в котором лежит текущая страница: ссылка «Назад»; пусто - страница на верхнем уровне */
    public static function getParentLink(): string
    {
        return (string)(array_slice(static::getTrail(), -2, 1)[0]['link'] ?? '');
    }

    protected function content(): string
    {
        $this->crumbs = static::getTrail();

        $cnt = count($this->crumbs);
        if ($cnt > 1) {
            $crumbs = [];
            $i = 0;
            foreach ($this->crumbs as $crumb) {
                $crumbs[] = $i + 1 < $cnt ? '<a href="' . $crumb['link'] . '">' . $crumb['name'] . '</a>' : '<span>' . $crumb['name'] . '</span>';
                $i++;
            }
            return $this->render(__DIR__ . '/breadcrumbs.tpl', ['crumbs' => $crumbs]);
        }
        return '';
    }

    public static function get(): array
    {
        $arr = self::$arr;
        foreach (self::$skip as $s) {
            unset($arr[$s]);
        }

        return $arr;
    }

    public static function getLast(): array
    {
        return self::$arr[array_key_last(self::$arr)] ?? [];
    }

    public static function remove($link): void
    {
        self::$skip[] = md5($link);
    }

    /** Убирает все добавленные крошки */
    public static function reset(): void
    {
        self::$arr = [];
        self::$skip = [];
    }

    /** Добавляет крошку в конец пути: сначала разделы, последней - текущая страница */
    public static function add($name, $link): void
    {
        if (!isset(self::$arr[md5($link)])) {
            self::$arr[md5($link)] = ['name' => $name, 'link' => $link];
        }
    }
}
