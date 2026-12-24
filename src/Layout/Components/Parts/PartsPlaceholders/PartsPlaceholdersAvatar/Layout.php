<?php

namespace Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar;

use Simflex\Core\Layout\LayoutBase;

/**
 * Заглушки (Figma Parts/placeholders, design-parts-placeholders.md): аватар (картинка, инициалы или силуэт, круг)
 * и «нет картинки» вместо изображения
 */
class Layout extends LayoutBase
{
    /**
     * @param string $name Имя: текстовая альтернатива аватара и источник инициалов
     * @param string $image Адрес картинки; пусто — инициалы или силуэт
     */
    public static function drawPartsPlaceholdersAvatar(
        string           $name,
        string           $image = '',
        PartsPlaceholdersAvatarSize       $size = PartsPlaceholdersAvatarSize::Medium,
        PartsPlaceholdersAvatarStyle      $style = PartsPlaceholdersAvatarStyle::Initials,
        PartsPlaceholdersAvatarTheme $theme = PartsPlaceholdersAvatarTheme::Light,
        string           $className = '',
    ): string {
        $initials = static::getInitials($name);
        if ($initials === '') {
            $style = PartsPlaceholdersAvatarStyle::Silhouette;
        }

        return static::draw(['view' => 'avatar'] + compact('name', 'image', 'initials', 'className') + [
            'size' => $size->value,
            'style' => $style->value,
            'theme' => $theme->value,
        ]);
    }

    /**
     * Заглушка «нет картинки»: иконка image на подложке, размер задаёт родитель
     * @param string $label Текстовая альтернатива
     */
    public static function drawPartsPlaceholdersAvatarNoImage(
        string           $label = 'Нет изображения',
        PartsPlaceholdersAvatarTheme $theme = PartsPlaceholdersAvatarTheme::Light,
        string           $className = '',
    ): string {
        return static::draw(['view' => 'no-image'] + compact('label', 'className') + ['theme' => $theme->value]);
    }

    /**
     * @return string До двух первых букв слов имени, заглавными: «Иван Петров» → «ИП»
     */
    public static function getInitials(string $name): string
    {
        $words = preg_split('/[\s._-]+/u', trim($name), -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $letters = array_map(fn(string $word) => mb_substr($word, 0, 1), array_slice($words, 0, 2));

        return mb_strtoupper(implode('', $letters));
    }
}
