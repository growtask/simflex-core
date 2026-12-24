<?php

/**
 * Демо BaseFormMailing: подписка на рассылку с согласием и без, состояние отправки (витрина Layout\LayoutShowcase)
 * @var string $theme Тема витрины: light или dark
 */

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackState;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormMailing\BaseFormMailingTheme;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormMailing\Layout as BaseFormMailing;

$theme = BaseFormMailingTheme::from($theme);

?>
<h3 class="ui-showcase__subtitle ui-m">С согласием</h3>
<div class="ui-showcase__row" style="display: block; max-width: 760px;">
    <?= BaseFormMailing::drawBaseFormMailing(theme: $theme, guard: false) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Без согласия</h3>
<div class="ui-showcase__row" style="display: block; max-width: 760px;">
    <?= BaseFormMailing::drawBaseFormMailing(consent: false, theme: $theme, guard: false) ?>
</div>

<h3 class="ui-showcase__subtitle ui-m">Отправка</h3>
<div class="ui-showcase__row" style="display: block; max-width: 760px;">
    <?= BaseFormMailing::drawBaseFormMailing(
        consent: false,
        values: ['email' => 'ivan@example.com'],
        state: BaseFormCallbackState::Sending,
        theme: $theme,
        guard: false,
    ) ?>
</div>
