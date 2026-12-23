<?php

/**
 * Демо InfoFaq: три группы вопросов и группа без заголовка (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Info\Faq\InfoFaq\InfoFaqTheme;
use Simflex\Core\Layout\Components\Info\Faq\InfoFaq\Layout as InfoFaq;

$faqTheme = InfoFaqTheme::from($theme);
$answer = '<p>Ответ на вопрос: любой HTML, в том числе <a href="#faq">ссылка</a>.</p>';
$questions = static fn(array $titles): array => array_map(
    static fn(string $title): array => ['title' => $title, 'text' => $answer],
    $titles
);

?>
<?= InfoFaq::drawInfoFaq(
    groups: [
        ['title' => 'Заказ и оплата', 'items' => $questions([
            'Как оформить заказ?', 'Можно ли изменить заказ?', 'Какие есть способы оплаты?',
            'Когда списываются деньги?', 'Как получить чек?', 'Можно ли оплатить частями?',
        ])],
        ['title' => 'Доставка', 'items' => $questions([
            'Сколько стоит доставка?', 'Как отследить заказ?', 'Где пункты выдачи?', 'Доставляете ли в выходные?',
        ])],
        ['title' => 'Возврат', 'items' => $questions(['Как вернуть товар?', 'Когда вернут деньги?', 'Что нельзя вернуть?'])],
    ],
    theme: $faqTheme,
) ?>
<h3 class="ui-showcase__subtitle ui-m">Без заголовка группы</h3>
<?= InfoFaq::drawInfoFaq(
    groups: [['items' => $questions(['Как связаться с поддержкой?', 'Где посмотреть бонусы?'])]],
    theme: $faqTheme,
) ?>
