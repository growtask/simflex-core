<?php

namespace Simflex\Core\Layout\Components\Email\EmailRequests\EmailRequestsMain;

enum EmailRequestsMainType: string
{
    case Callback = 'callback';
    case ServiceRequest = 'service-request';
}
