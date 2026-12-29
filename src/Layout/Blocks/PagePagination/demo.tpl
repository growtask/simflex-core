<?php

/**
 * Демо секции «Пагинация»: первая страница и середина списка (витрина Layout\LayoutShowcase, раздел «Секции»)
 * @var string $theme Тема витрины; у секций страницы одна тема, поэтому не используется
 */

use Simflex\Core\Layout\Blocks\PagePagination\Layout as PagePagination;

?>
<?= PagePagination::drawPagePagination(1, 20, '#page-{page}') ?>
<?= PagePagination::drawPagePagination(10, 20, '#page-{page}') ?>
