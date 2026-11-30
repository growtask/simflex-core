<?php

namespace Simflex\Core\Helpers;

/**
 * IP-адреса: проверка вхождения в подсети (IPv4 и IPv6)
 */
class Ip
{
    /**
     * Адрес входит в один из диапазонов: IP (`127.0.0.1`, `::1`) или подсеть CIDR (`10.0.0.0/8`, `fc00::/7`).
     * Неверный адрес не входит никуда, неверный диапазон пропускается
     *
     * @param string[] $ranges
     */
    public static function isInRanges(string $ip, array $ranges): bool
    {
        if (filter_var($ip, FILTER_VALIDATE_IP) === false) {
            return false;
        }
        $address = (string)inet_pton($ip);
        foreach ($ranges as $range) {
            if (self::isInRange($address, (string)$range)) {
                return true;
            }
        }

        return false;
    }

    /**
     * @param string $address Адрес в двоичном виде (inet_pton)
     */
    private static function isInRange(string $address, string $range): bool
    {
        [$subnet, $bits] = str_contains($range, '/') ? explode('/', $range, 2) : [$range, null];
        if (filter_var($subnet, FILTER_VALIDATE_IP) === false) {
            return false;
        }
        $subnetAddress = (string)inet_pton($subnet);
        $maxBits = strlen($address) * 8;
        if (strlen($subnetAddress) !== strlen($address)) {
            return false;
        }
        if ($bits === null) {
            $bits = $maxBits;
        } elseif (!ctype_digit($bits) || (int)$bits > $maxBits) {
            return false;
        }
        $bits = (int)$bits;
        $bytes = intdiv($bits, 8);
        if (substr($address, 0, $bytes) !== substr($subnetAddress, 0, $bytes)) {
            return false;
        }
        $restBits = $bits % 8;
        if ($restBits === 0) {
            return true;
        }
        $mask = (0xff << (8 - $restBits)) & 0xff;

        return (ord($address[$bytes]) & $mask) === (ord($subnetAddress[$bytes]) & $mask);
    }
}
