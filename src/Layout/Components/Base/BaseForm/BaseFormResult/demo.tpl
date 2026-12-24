<?php

/**
 * Демо BaseFormResult: успех и ошибка в двух раскладках, без маркера и кнопки (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult\BaseFormResultStyle;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult\BaseFormResultTheme;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult\BaseFormResultType;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormResult\Layout as BaseFormResult;

$theme = BaseFormResultTheme::from($theme);

?>
<?php foreach (BaseFormResultStyle::cases() as $style): ?>
    <?php foreach (BaseFormResultType::cases() as $type): ?>
        <h3 class="ui-showcase__subtitle ui-m"><?= $style->name ?> · <?= $type->name ?></h3>
        <div class="ui-showcase__row" style="display: block; max-width: 760px;">
            <?= BaseFormResult::drawBaseFormResult(
                title: $style === BaseFormResultStyle::Success ? 'Заявка отправлена' : 'Не удалось отправить',
                text: $style === BaseFormResultStyle::Success
                    ? 'Мы свяжемся с вами в ближайшее время'
                    : 'Попробуйте ещё раз немного позже',
                buttonText: $style === BaseFormResultStyle::Success ? 'OK' : 'Повторить',
                style: $style,
                type: $type,
                theme: $theme,
            ) ?>
        </div>
    <?php endforeach; ?>
<?php endforeach; ?>

<h3 class="ui-showcase__subtitle ui-m">Без маркера и кнопки</h3>
<div class="ui-showcase__row" style="display: block; max-width: 760px;">
    <?= BaseFormResult::drawBaseFormResult(title: 'Готово', text: 'Данные сохранены', buttonText: '', marker: false, theme: $theme) ?>
</div>
