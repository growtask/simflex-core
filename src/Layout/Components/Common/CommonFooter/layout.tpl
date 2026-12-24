<?php
/** @var array $data */

use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\UIButtonsMainStyle;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsMain\Layout as Button;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\UILinksContactType;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksContact\Layout as Contact;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandLogo\Layout as PartsBrandLogo;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandMadeBy\Layout as PartsBrandMadeBy;
use Simflex\Core\Layout\Components\Parts\PartsBrand\PartsBrandMadeIn\Layout as PartsBrandMadeIn;
use Simflex\Core\Layout\Components\UI\UISeparator\Layout as UISeparator;
use Simflex\Core\Layout\Components\UI\UISeparator\UISeparatorOrientation;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\Layout as Social;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallNetwork;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallSize;
use Simflex\Core\Layout\Components\UI\UIButtons\UIButtonsSocialSmall\UIButtonsSocialSmallTheme;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\Layout as Tab;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainSize;
use Simflex\Core\Layout\Components\UI\UITabs\UITabsMain\UITabsMainStyle;

$e = fn(string $s): string => htmlspecialchars($s, ENT_QUOTES, 'UTF-8');
$columns = $data['columns'];
$buttonAttrs = $data['modal'] !== '' ? ['data-modal' => $data['modal']] : [];
?>

<footer class="<?= $e(trim('footer ' . ($data['className'] ?? ''))) ?>">
    <?php // Контейнер: слева контакты, затем вертикальная линия и колонки меню ?>
    <div class="footer__container">
        <div class="footer__contact-us">
            <div class="footer__callback">
                <?= PartsBrandLogo::drawPartsBrandLogo(
                    className: 'footer__logo',
                    name: $data['logoName'],
                    src: $data['logoSrc']
                ) ?>
                <?= Button::drawUIButtonsMain(
                    className: 'footer__button',
                    text: $data['callbackText'],
                    style: UIButtonsMainStyle::Primary,
                    size: UIButtonsMainSize::Medium,
                    attributes: $buttonAttrs
                ) ?>
            </div>

            <?php if ($data['phone'] !== '' || $data['email'] !== '' || $data['socials']): ?>
                <div class="footer__contacts">
                    <?php if ($data['phone'] !== ''): ?>
                        <div class="footer__phone">
                            <span class="footer__desc">Телефон:</span>
                            <?= Contact::drawUILinksContact(
                                text: $data['phone'],
                                value: $data['phone'],
                                type: UILinksContactType::Phone,
                                size: UILinksContactSize::Small
                            ) ?>
                        </div>
                    <?php endif; ?>

                    <?php if ($data['email'] !== ''): ?>
                        <div class="footer__mail">
                            <span class="footer__desc">Почта:</span>
                            <?= Contact::drawUILinksContact(
                                text: $data['email'],
                                value: $data['email'],
                                type: UILinksContactType::Email,
                                size: UILinksContactSize::Small
                            ) ?>
                        </div>
                    <?php endif; ?>

                    <?php if ($data['socials']): ?>
                        <div class="footer__socials-container">
                            <span class="footer__desc">Соцсети:</span>
                            <div class="footer__socials">
                                <?php foreach ($data['socials'] as $network => $href): ?>
                                    <?= Social::drawUIButtonsSocialSmall(
                                        network: UIButtonsSocialSmallNetwork::from($network),
                                        href: $href,
                                        size: UIButtonsSocialSmallSize::Small,
                                        theme: UIButtonsSocialSmallTheme::Dark
                                    ) ?>
                                <?php endforeach; ?>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        </div>

        <?php if ($columns): ?>
            <?= UISeparator::drawUISeparator(className: 'footer__line', orientation: UISeparatorOrientation::Vertical) ?>

            <nav class="footer__menu" aria-label="Меню подвала">
                <?php foreach ($columns as $column): ?>
                    <div class="footer__column">
                        <p class="footer__column-title"><?= $e(rtrim($column['title'], ':')) ?>:</p>
                        <ul class="footer__tab-list">
                            <?php foreach ($column['links'] as $link): ?>
                                <li class="footer__tab-item">
                                    <?= Tab::drawUITabsMain(
                                        text: $e($link['text']),
                                        link: $link['href'],
                                        style: UITabsMainStyle::Flat,
                                        size: UITabsMainSize::Small,
                                        active: !empty($link['active'])
                                    ) ?>
                                </li>
                            <?php endforeach; ?>
                        </ul>
                    </div>
                <?php endforeach; ?>
            </nav>
        <?php endif; ?>
    </div>

    <?= UISeparator::drawUISeparator(className: 'footer__bottom-line') ?>

    <div class="footer__bottom-info">
        <p class="footer__copyright">© <?= $e($data['company']) ?> <?= (int)$data['year'] ?></p>
        <div class="footer__dev-info">
            <?= PartsBrandMadeIn::drawPartsBrandMadeIn(
                className: 'footer__made-in',
                href: $data['madeInHref'],
                name: $data['madeInName'],
                label: 'Создано в студии ' . $data['madeInName']
            ) ?>
            <?= PartsBrandMadeBy::drawPartsBrandMadeBy(
                className: 'footer__made-by',
                href: $data['madeByHref'],
                name: $data['madeByName'],
                label: 'Сайт работает на ' . $data['madeByName']
            ) ?>
        </div>
    </div>
</footer>
