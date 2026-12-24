<?php

/** @var array $data */

use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\Layout as Link;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\UILinksMainSize;
use Simflex\Core\Layout\Components\UI\UILinks\UILinksMain\UILinksMainTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxSize;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxStyle;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\UISwitchesCheckBoxTheme;
use Simflex\Core\Layout\Components\UI\UISwitches\UISwitchesCheckBox\Layout as Checkbox;

$link = Link::drawUILinksMain(
    className: 'consent__link',
    text: htmlspecialchars($data['linkText']),
    href: $data['policyUrl'],
    size: UILinksMainSize::Medium,
    theme: UILinksMainTheme::from($data['theme']),
);
?>
<?= Checkbox::drawUISwitchesCheckBox(
    className: trim("consent consent-theme_{$data['theme']} {$data['className']}"),
    text: htmlspecialchars($data['text']) . ' ' . $link,
    style: UISwitchesCheckBoxStyle::Solid,
    size: UISwitchesCheckBoxSize::Small,
    theme: UISwitchesCheckBoxTheme::from($data['theme']),
    attributes: $data['attributes'],
    error: $data['error'],
) ?>
