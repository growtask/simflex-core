<?php

namespace Simflex\Core\Admin\Fields;

use Simflex\Core\Auth\Password;

class FieldPassword extends Field
{
    public function __construct($row)
    {
        parent::__construct($row);
        if (empty($this->help)) {
            $this->help = 'Оставьте пустым, если не требуется изменить';
        }
    }

    public function input($value): string
    {
        return $this->render('password', ['name' => $this->inputName()]);
    }

    public function getPOST(bool $simple = false, string|int|null $group = null): mixed
    {
        $password = $this->getRequest()->request($this->name);
        if (!is_string($password) || $password === '') {
            return $password;
        }

        return Password::hash($password);
    }
}
