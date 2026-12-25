<?php

namespace Simflex\Core\Layout\Components\Email\EmailFeedback\EmailFeedbackMain;

enum EmailFeedbackMainType: string
{
    case QuestionAnswered = 'question-answered';
    case ReviewPublished = 'review-published';
    case ReviewRejected = 'review-rejected';
}
