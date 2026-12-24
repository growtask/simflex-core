<?php

namespace Simflex\Core\Admin;

use Simflex\Core\Layout\Components\UI\UIFeedback\UIFeedbackNotice\UIFeedbackNoticeStyle;

/**
 * Уровень уведомления админки (Notice): определяет оформление компонента Notice
 */
enum NoticeLevel: string
{
    case Info = 'info';
    case Warning = 'warning';
    case Error = 'error';

    public function getStyle(): UIFeedbackNoticeStyle
    {
        return match ($this) {
            self::Info => UIFeedbackNoticeStyle::Info,
            self::Warning => UIFeedbackNoticeStyle::Alert,
            self::Error => UIFeedbackNoticeStyle::Error,
        };
    }
}
