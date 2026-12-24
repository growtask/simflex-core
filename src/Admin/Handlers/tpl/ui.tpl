<?php

/**
 * Витрина компонентов (Handlers\Ui)
 * @var \Simflex\Core\Admin\Handlers\Ui $this
 * @var list<string> $iconIds
 */

use Simflex\Core\Admin\Handlers\Ui;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavBreadcrumbs\BaseNavBreadcrumbsTheme;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavBreadcrumbs\Layout as Breadcrumbs;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavPagination\Layout as Pagination;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavPagination\BaseNavPaginationTheme;
use Simflex\Core\Layout\Components\Base\BaseNav\BaseNavPagination\BaseNavPaginationType;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\Layout as LoaderIcon;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainSize;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainStyle;
use Simflex\Core\Layout\Components\UI\UILoaders\UILoadersMain\UILoadersMainTheme;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarSize;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarStyle;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\Layout as Placeholder;
use Simflex\Core\Layout\Components\Parts\PartsPlaceholders\PartsPlaceholdersAvatar\PartsPlaceholdersAvatarTheme;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\UIBadgesMainStyle;
use Simflex\Core\Layout\Components\UI\UIBadges\UIBadgesMain\Layout as UIBadgesMain;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainState;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\UIButtonsIconSmallTheme;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsIconSmall\Layout as ButtonIcon;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainSize;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\UIDropdownMainTheme;
use Simflex\Core\Layout\Components\UI\UIDropdown\UIDropdownMain\Layout as Dropdown;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\Layout as Notice;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\Layout as SortButton;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonStyle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSortButton\UISwitchesSortButtonTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSort\UISwitchesSortDirection;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\Layout as Stepper;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainFill;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainSize;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainStyle;
use Simflex\Core\Layout\Components\UI\UIStepper\UIStepperMain\UIStepperMainTheme;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeStyle;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeTheme;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackToast\Layout as Toast;
use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackToast\UIFeedbackToastStyle;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\Layout as Tooltip;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainPosition;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainStyle;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipMain\UITooltipMainTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\Layout as Checkbox;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\Layout as Radio;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesRadio\UISwitchesRadioTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainTheme;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\Layout as UITagsMain;
use Simflex\Core\Layout\Components\UI\UITags\UITagsMain\UITagsMainTheme;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\Layout as TextInput;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainKind;
use Simflex\Core\Layout\Components\UI\UIInputs\UIInputsMain\UIInputsMainTheme;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\Layout as UITextareaMain;
use Simflex\Core\Layout\Components\UI\UITextarea\UITextareaMain\UITextareaMainTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\Layout as Toggle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesToggle\UISwitchesToggleTheme;
use Simflex\Core\Layout\Components\UI\UITooltip\UITooltipInfo\Layout as UITooltipInfo;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesSort\Layout as Sort;

?>
<div class="ui-showcase">
    <div class="ui-showcase__widths" role="group" aria-label="Открыть витрину в окне ширины макета">
        <?php foreach (Ui::WIDTHS as $width): ?>
            <?= Button::drawUIButtonsMain(
                text: (string)$width,
                style: UIButtonsMainStyle::Secondary,
                size: UIButtonsMainSize::Small,
                attributes: ['data-ui-width' => (string)$width],
            ) ?>
        <?php endforeach; ?>
    </div>

    <?php foreach (Ui::THEMES as $theme => $themeName): ?>
        <section class="ui-showcase__theme ui-showcase__theme_<?= $theme ?>" aria-label="<?= $themeName ?> тема">
            <h2 class="ui-showcase__title heading-h4"><?= $themeName ?> тема</h2>

            <h3 class="ui-showcase__subtitle ui-m">Buttons/main</h3>
            <?php foreach (UIButtonsMainSize::cases() as $size): ?>
                <div class="ui-showcase__row">
                    <?php foreach (UIButtonsMainStyle::cases() as $style): ?>
                        <?= Button::drawUIButtonsMain(
                            text: $style->name,
                            icon: 'plus',
                            style: $style,
                            size: $size,
                            theme: UIButtonsMainTheme::from($theme),
                        ) ?>
                    <?php endforeach; ?>
                    <?= Button::drawUIButtonsMain(
                        text: 'disabled',
                        size: $size,
                        theme: UIButtonsMainTheme::from($theme),
                        disabled: true,
                    ) ?>
                </div>
            <?php endforeach; ?>

            <h3 class="ui-showcase__subtitle ui-m">Buttons/icon-small</h3>
            <div class="ui-showcase__row">
                <?php foreach (UIButtonsIconSmallStyle::cases() as $style): ?>
                    <?php foreach (['close', 'copy', 'trash', 'pencil-line'] as $icon): ?>
                        <?= ButtonIcon::drawUIButtonsIconSmall(
                            icon: $icon,
                            label: $icon,
                            style: $style,
                            theme: UIButtonsIconSmallTheme::from($theme),
                        ) ?>
                    <?php endforeach; ?>
                    <?= ButtonIcon::drawUIButtonsIconSmall(
                        icon: 'close',
                        label: 'disabled',
                        style: $style,
                        theme: UIButtonsIconSmallTheme::from($theme),
                        disabled: true,
                    ) ?>
                <?php endforeach; ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Tooltip/main, Tooltip/info</h3>
            <div class="ui-showcase__row ui-showcase__row_tooltips">
                <?php foreach (UITooltipMainPosition::cases() as $position): ?>
                    <?= Tooltip::drawUITooltipMain(
                        Button::drawUIButtonsMain(
                            text: $position->name,
                            style: UIButtonsMainStyle::Secondary,
                            size: UIButtonsMainSize::Small,
                            theme: UIButtonsMainTheme::from($theme),
                        ),
                        'Подсказка: тултип стоит с противоположной стороны от стрелки',
                        position: $position,
                        theme: UITooltipMainTheme::from($theme),
                    ) ?>
                <?php endforeach; ?>
                <?= Tooltip::drawUITooltipMain(
                    Button::drawUIButtonsMain(text: 'error', size: UIButtonsMainSize::Small, theme: UIButtonsMainTheme::from($theme)),
                    'Неверный email',
                    style: UITooltipMainStyle::Error,
                    theme: UITooltipMainTheme::from($theme),
                ) ?>
                <?= UITooltipInfo::drawUITooltipInfo('Короткое пояснение термина', UITooltipMainTheme::from($theme)) ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Feedback/notice</h3>
            <div class="ui-showcase__grid">
                <?php foreach (UIFeedbackNoticeStyle::cases() as $style): ?>
                    <?= Notice::drawUIFeedbackNotice(
                        title: 'Заголовок ' . $style->value,
                        text: 'Строка под заголовком: что случилось и что делать',
                        style: $style,
                        theme: UIFeedbackNoticeTheme::from($theme),
                        close: true,
                        buttons: Button::drawUIButtonsMain(
                            text: 'Действие',
                            style: UIButtonsMainStyle::Monochrome,
                            size: UIButtonsMainSize::Small,
                            theme: UIButtonsMainTheme::from($theme),
                        ),
                    ) ?>
                <?php endforeach; ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">nav/breadcrumbs</h3>
            <?= Breadcrumbs::drawBaseNavBreadcrumbs(
                [
                    ['name' => 'Каталог', 'link' => '#catalog'],
                    ['name' => 'Товары', 'link' => '#products'],
                    ['name' => 'Категория', 'link' => '#category'],
                    ['name' => 'Ноутбук Apple MacBook Air'],
                ],
                homeLink: '#home',
                theme: BaseNavBreadcrumbsTheme::from($theme),
            ) ?>

            <h3 class="ui-showcase__subtitle ui-m">nav/pagination</h3>
            <?php foreach ([1, 10, 20] as $page): ?>
                <?= Pagination::drawBaseNavPagination($page, 20, '#page-{page}', theme: BaseNavPaginationTheme::from($theme)) ?>
            <?php endforeach; ?>
            <?= Pagination::drawBaseNavPagination(
                10,
                20,
                '#page-{page}',
                type: BaseNavPaginationType::Compact,
                theme: BaseNavPaginationTheme::from($theme),
                search: false,
            ) ?>

            <h3 class="ui-showcase__subtitle ui-m">placeholders/avatar, no-image</h3>
            <div class="ui-showcase__row">
                <?php foreach (PartsPlaceholdersAvatarSize::cases() as $size): ?>
                    <?= Placeholder::drawPartsPlaceholdersAvatar('Иван Петров', size: $size, theme: PartsPlaceholdersAvatarTheme::from($theme)) ?>
                    <?= Placeholder::drawPartsPlaceholdersAvatar(
                        'Иван Петров',
                        size: $size,
                        style: PartsPlaceholdersAvatarStyle::Silhouette,
                        theme: PartsPlaceholdersAvatarTheme::from($theme),
                    ) ?>
                <?php endforeach; ?>
                <span class="ui-showcase__image"><?= Placeholder::drawPartsPlaceholdersAvatarNoImage(theme: PartsPlaceholdersAvatarTheme::from($theme)) ?></span>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Tabs/main</h3>
            <div class="ui-showcase__row">
                <?php foreach (UITabsMainStyle::cases() as $style): ?>
                    <?= Tab::drawUITabsMain(text: $style->name, style: $style, theme: UITabsMainTheme::from($theme)) ?>
                    <?= Tab::drawUITabsMain(text: 'active', style: $style, theme: UITabsMainTheme::from($theme), active: true) ?>
                <?php endforeach; ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Inputs/main, textarea</h3>
            <div class="ui-showcase__row">
                <?= TextInput::drawUIInputsMain(
                    placeholder: 'Название',
                    labelText: 'Название',
                    theme: UIInputsMainTheme::from($theme),
                ) ?>
                <?= TextInput::drawUIInputsMain(
                    placeholder: 'Email',
                    theme: UIInputsMainTheme::from($theme),
                    value: 'admin@',
                    error: 'Неверный email',
                ) ?>
                <?= TextInput::drawUIInputsMain(
                    placeholder: 'Пароль',
                    theme: UIInputsMainTheme::from($theme),
                    id: 'ui-password-' . $theme,
                    kind: UIInputsMainKind::Password,
                    value: 'secret',
                ) ?>
                <?= TextInput::drawUIInputsMain(
                    placeholder: 'Логин',
                    theme: UIInputsMainTheme::from($theme),
                    value: 'admin',
                    success: true,
                ) ?>
                <?= UITextareaMain::drawUITextareaMain(placeholder: 'Описание', theme: UITextareaMainTheme::from($theme)) ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Dropdown/input, Dropdown/main</h3>
            <div class="ui-showcase__row ui-showcase__row_dropdowns">
                <span class="ui-showcase__field">
                    <?= Dropdown::drawUIDropdownMainSelect(
                        'ui_status_' . $theme,
                        ['new' => 'Новый', 'work' => 'В работе', 'done' => 'Выполнен', 'cancel' => 'Отменён'],
                        'work',
                        theme: UIDropdownMainTheme::from($theme),
                        attributes: ['aria-label' => 'Статус'],
                    ) ?>
                </span>
                <span class="ui-showcase__field">
                    <?= Dropdown::drawUIDropdownMainSelect(
                        'ui_city_' . $theme,
                        array_combine(
                            range(1, 12),
                            ['Москва', 'Санкт-Петербург', 'Новосибирск', 'Екатеринбург', 'Казань', 'Нижний Новгород',
                                'Челябинск', 'Самара', 'Омск', 'Ростов-на-Дону', 'Уфа', 'Красноярск']
                        ),
                        placeholder: 'Город',
                        size: UIDropdownMainSize::Small,
                        theme: UIDropdownMainTheme::from($theme),
                        search: true,
                        attributes: ['aria-label' => 'Город'],
                    ) ?>
                </span>
                <?= Dropdown::drawUIDropdownMainMenu(
                    ButtonIcon::drawUIButtonsIconSmall(
                        icon: 'dots-vertical',
                        label: 'Ещё',
                        style: UIButtonsIconSmallStyle::Secondary,
                        theme: UIButtonsIconSmallTheme::from($theme),
                    ),
                    [
                        ['text' => 'Редактировать', 'icon' => 'pencil-line', 'link' => '#edit'],
                        ['text' => 'Копировать', 'icon' => 'copy'],
                        ['text' => 'Удалить', 'icon' => 'trash'],
                    ],
                    theme: UIDropdownMainTheme::from($theme),
                    side: 'left',
                ) ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Switches/sort, sort-button</h3>
            <div class="ui-showcase__row">
                <?php foreach (UISwitchesSortDirection::cases() as $direction): ?>
                    <?php foreach (UISwitchesSortButtonStyle::cases() as $style): ?>
                        <?= Sort::drawUISwitchesSort(
                            'Название',
                            '#asc',
                            '#desc',
                            $direction,
                            $style,
                            UISwitchesSortButtonTheme::from($theme),
                        ) ?>
                    <?php endforeach; ?>
                <?php endforeach; ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Stepper/main</h3>
            <div class="ui-showcase__row">
                <?php foreach (UIStepperMainSize::cases() as $size): ?>
                    <?= Stepper::drawUIStepperMain(
                        'ui_npp_' . $theme,
                        1,
                        min: 1,
                        max: 5,
                        size: $size,
                        theme: UIStepperMainTheme::from($theme),
                    ) ?>
                <?php endforeach; ?>
                <?= Stepper::drawUIStepperMain(
                    'ui_npp2_' . $theme,
                    5,
                    max: 5,
                    style: UIStepperMainStyle::Input,
                    fill: UIStepperMainFill::Outline,
                    theme: UIStepperMainTheme::from($theme),
                    error: 'Осталось только 5',
                ) ?>
                <?= Stepper::drawUIStepperMain('ui_npp3_' . $theme, 3, theme: UIStepperMainTheme::from($theme), loading: true) ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Switches</h3>
            <div class="ui-showcase__row">
                <?= Checkbox::drawUISwitchesCheckBox(text: 'Чекбокс', theme: UISwitchesCheckBoxTheme::from($theme)) ?>
                <?= Radio::drawUISwitchesRadio(text: 'Радио', id: 'ui-radio-' . $theme, theme: UISwitchesRadioTheme::from($theme)) ?>
                <?= Toggle::drawUISwitchesToggle(text: 'Переключатель', theme: UISwitchesToggleTheme::from($theme)) ?>
            </div>

            <h3 class="ui-showcase__subtitle ui-m">Badges, Tags</h3>
            <div class="ui-showcase__row">
                <?php foreach (UIBadgesMainStyle::cases() as $style): ?>
                    <?= UIBadgesMain::drawUIBadgesMain(text: $style->name, style: $style) ?>
                <?php endforeach; ?>
                <?= UITagsMain::drawUITagsMain(text: 'Тег', theme: UITagsMainTheme::from($theme)) ?>
                <?= UITagsMain::drawUITagsMain(text: 'Статус: новый', theme: UITagsMainTheme::from($theme), icon: 'filter', close: true) ?>
                <?= Toggle::drawUISwitchesToggle(
                    text: 'disabled',
                    theme: UISwitchesToggleTheme::from($theme),
                    attributes: ['disabled' => 'disabled', 'checked' => 'checked'],
                ) ?>
                <?= Radio::drawUISwitchesRadio(
                    text: 'disabled',
                    id: 'ui-radio-disabled-' . $theme,
                    theme: UISwitchesRadioTheme::from($theme),
                    attributes: ['disabled' => 'disabled', 'checked' => 'checked'],
                ) ?>
                <?= Button::drawUIButtonsMain(text: 'success', state: UIButtonsMainState::Success, size: UIButtonsMainSize::Small) ?>
                <?= Button::drawUIButtonsMain(text: 'error', state: UIButtonsMainState::Error, size: UIButtonsMainSize::Small) ?>
                <?= LoaderIcon::drawUILoadersMain(theme: UILoadersMainTheme::from($theme)) ?>
                <?= LoaderIcon::drawUILoadersMain(UILoadersMainSize::Small, UILoadersMainStyle::Monochrome, UILoadersMainTheme::from($theme)) ?>
            </div>
        </section>
    <?php endforeach; ?>

    <section class="ui-showcase__theme" aria-label="Тосты">
        <h2 class="ui-showcase__title heading-h4">Feedback/toast</h2>
        <div class="ui-showcase__row">
            <?php foreach (UIFeedbackToastStyle::cases() as $style): ?>
                <?= Toast::drawUIFeedbackToast(
                    'Изменения сохранены',
                    $style,
                    icon: true,
                    actionText: 'Отменить',
                    timer: true,
                    timeout: 600000,
                ) ?>
            <?php endforeach; ?>
        </div>
        <div class="ui-showcase__row">
            <?php foreach (UIFeedbackToastStyle::cases() as $style): ?>
                <?= Button::drawUIButtonsMain(
                    text: 'sfToast ' . $style->value,
                    style: UIButtonsMainStyle::Secondary,
                    size: UIButtonsMainSize::Small,
                    attributes: ['data-ui-toast' => $style->value],
                ) ?>
            <?php endforeach; ?>
        </div>
    </section>

    <section class="ui-showcase__theme" aria-label="Иконки">
        <h2 class="ui-showcase__title heading-h4">Иконки (<?= count($iconIds) ?>)</h2>
        <ul class="ui-showcase__icons">
            <?php foreach ($iconIds as $iconId): ?>
                <li class="ui-showcase__icon" title="<?= $iconId ?>">
                    <?= renderIcon($iconId, 'ui-showcase__icon-svg') ?>
                    <span class="text-t4"><?= $iconId ?></span>
                </li>
            <?php endforeach; ?>
        </ul>
    </section>
</div>
<?= Toast::drawUIFeedbackToastStack() ?>
<script>
    document.querySelectorAll('[data-ui-toast]').forEach((button) => {
        button.addEventListener('click', () => window.sfToast('Тост ' + button.dataset.uiToast, {
            type: button.dataset.uiToast,
            action: {text: 'Повторить', onClick: () => {}},
        }));
    });

    // ширина макета: витрина открывается в окне этой ширины
    document.querySelectorAll('[data-ui-width]').forEach((button) => {
        button.addEventListener('click', () => {
            window.open(location.href, 'ui-' + button.dataset.uiWidth, 'width=' + button.dataset.uiWidth + ',height=900');
        });
    });
</script>
