<?php

namespace Simflex\Core\Layout\Components\Base\BaseForm\BaseFormMailing;

use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackLayout;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackState;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\BaseFormCallbackTheme;
use Simflex\Core\Layout\Components\Base\BaseForm\BaseFormCallback\Layout as BaseFormCallback;
use Simflex\Core\Layout\LayoutBase;
use Simflex\Core\Layout\LayoutManager;

/**
 * Подписка на рассылку (Figma Form/mailing): поле почты с кнопкой, необязательные капча и согласие. Собрана из
 * BaseFormCallback (те же проверка, отправка и результат на месте формы), поэтому адрес приёма и ответ сервера
 * такие же, как у формы «Связаться с нами»
 */
class Layout extends LayoutBase
{
    /**
     * @param string $action Адрес приёма подписки
     * @param string $captcha HTML виджета капчи
     * @param bool $consent Согласие на обработку данных
     * @param array<string,string> $texts Тексты результата (successTitle, successText, successButton, errorTitle, ...)
     * @param array<string,mixed> $values Значения полей (email)
     * @param array<string,string> $errors Ошибки полей
     * @param bool $guard Защита от ботов (ловушка и токен)
     * @param bool $resultModal Результат в отдельном окне, форма остаётся на месте
     */
    public static function drawBaseFormMailing(
        string           $id = '',
        string           $action = '/form/mailing',
        string           $captcha = '',
        bool             $consent = true,
        string           $policyUrl = '/policy',
        string           $submitText = 'Подписаться',
        array            $texts = [],
        array            $values = [],
        array            $errors = [],
        bool             $guard = true,
        BaseFormCallbackState $state = BaseFormCallbackState::Default,
        BaseFormMailingTheme $theme = BaseFormMailingTheme::Light,
        string           $className = '',
        bool             $resultModal = false,
    ): string {
        LayoutManager::useLayout(static::class);

        return BaseFormCallback::drawBaseFormCallback(
            id: $id,
            action: $action,
            form: 'mailing',
            name: false,
            phone: false,
            email: true,
            comment: false,
            emailRequired: true,
            consent: $consent,
            policyUrl: $policyUrl,
            captcha: $captcha,
            guard: $guard,
            submitText: $submitText,
            values: $values,
            errors: $errors,
            texts: $texts + [
                'successTitle' => 'Вы подписаны',
                'successText' => 'Первое письмо придёт на вашу почту',
            ],
            layout: BaseFormCallbackLayout::Grid,
            state: $state,
            theme: BaseFormCallbackTheme::from($theme->value),
            className: trim('mailing ' . $className),
            resultModal: $resultModal,
        );
    }
}
