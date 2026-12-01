<?php

namespace Simflex\Core\Auth;

/**
 * Итог попытки входа (Login::attempt())
 */
enum LoginStatus: string
{
    /** Пользователь вошёл */
    case Success = 'success';
    /** Неверный логин или пароль, учётная запись неактивна или без нужной привилегии — для посетителя одно и то же */
    case Wrong = 'wrong';
    /** Вход закрыт защитой от перебора (LoginThrottle): пароль не проверялся */
    case Locked = 'locked';
}
