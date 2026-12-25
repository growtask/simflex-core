<?php

namespace Simflex\Core\Layout\Components\Email\EmailParts\EmailPartsOrder;

enum EmailPartsOrderStatus: string
{
    case Default = 'default';
    case Success = 'success';
    case Error = 'error';
}
