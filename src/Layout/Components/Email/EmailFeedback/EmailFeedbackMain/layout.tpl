<?php
/** @var array $data */

use Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsLayout\Layout as EmailPartsLayout;

echo EmailPartsLayout::drawEmailPartsLayout(...$data['layout'] + ['content' => $data['content']]);
