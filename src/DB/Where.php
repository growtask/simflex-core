<?php

namespace Simflex\Core\DB;

use ArrayAccess;
use Exception;

class Where implements ArrayAccess
{
    protected array $data = [];
    protected ?array $bind = null;
    /** @var array<string, mixed> Значения именованных параметров условий-строк (bind()) */
    protected array $fragmentBinds = [];

    /**
     * Конструктор Where.
     *
     * @param mixed $where Условия фильтра
     * @throws Exception
     */
    public function __construct(string|array|Where|Expr $where = [])
    {
        if ($where instanceof static) {
            $this->data = $where->data;
            $this->fragmentBinds = $where->fragmentBinds;
        }

        if (is_string($where) || $where instanceof Expr) {
            $this->data[] = $where;
        }

        /** @var array $where */
        if (is_array($where)) {
            $this->data = $where;
        }
    }

    public function offsetSet(mixed $offset, mixed $value): void
    {
        $this->bind = null;
        if (is_null($offset)) {
            $this->data[] = $value;
        } else {
            $this->data[$offset] = $value;
        }
    }

    public function offsetExists(mixed $offset): bool
    {
        return isset($this->data[$offset]);
    }

    public function offsetUnset(mixed $offset): void
    {
        $this->bind = null;
        unset($this->data[$offset]);
    }

    public function offsetGet(mixed $offset): mixed
    {
        return isset($this->data[$offset]) ? $this->data[$offset] : null;
    }

    /**
     * @throws Exception
     */
    public function __toString(): string
    {
        return $this->toString();
    }

    /**
     * Значения именованных параметров условий-строк: условие, которое не выражается массивом, пишется фрагментом
     * с плейсхолдером, значение передаётся отдельно. Работает везде, где принимается Where: AQ, bulkDelete(),
     * bulkUpdate(), DB::delete()
     *
     * ```php
     * Log::bulkDelete((new Where('time_create < :before'))->bind(['before' => $date]));
     * ```
     *
     * @param array<string, mixed> $binds Имя параметра без двоеточия => значение
     */
    public function bind(array $binds): static
    {
        $this->bind = null;
        $this->fragmentBinds = array_merge($this->fragmentBinds, $binds);
        return $this;
    }

    public function getBinds(): array
    {
        return $this->bind ?? $this->toArray()['bind'];
    }

    /**
     * Преобразует выражение WHERE в строку
     *
     * @param bool $withWhereWord Добавлять ли слово WHERE
     * @return string SQL-выражение WHERE
     * @throws Exception
     */
    public function toString(bool $withWhereWord = true, string $parameterPrefix = 'id_'): string
    {
        $counter = 0;
        $compiled = static::prepareData($this->data, $parameterPrefix, $counter);
        $this->bind = $compiled['bind'] + $this->fragmentBinds;
        return $compiled['result'] ? ($withWhereWord ? 'WHERE ' : '') . implode(' AND ', $compiled['result']) : '';
    }

    /**
     * @throws Exception
     */
    public function toArray(): array
    {
        $counter = 0;
        $compiled = static::prepareData($this->data, 'id_', $counter);
        $compiled['bind'] += $this->fragmentBinds;

        return $compiled;
    }

    /**
     * Подготавливает данные WHERE
     *
     * @param array $data Входные данные
     * @param string $parameterPrefix Префикс параметров выражения
     * @param int $counter Следующий номер параметра, общий для всех условий
     * @return array{result: array, bind: array}
     * @throws Exception
     */
    protected static function prepareData(array $data, string $parameterPrefix, int &$counter): array
    {
        $bind = [];
        $result = [];
        foreach ($data as $index => $value) {
            if ($value instanceof self) {
                $nested = static::prepareData($value->data, $parameterPrefix, $counter);
                array_push($result, ...$nested['result']);
                $bind += $nested['bind'] + $value->fragmentBinds;
                continue;
            }
            $wrappedIndex = implode('.', array_map(fn($i) => DB::wrapName($i), explode('.', $index)));

            if (is_array($value) && !$value) {
                continue;
            } elseif (is_null($value)) {
                $result[] = "$wrappedIndex IS NULL";
            } elseif ((string)$index !== (string)(int)$index) {
                if (is_array($value)) {
                    $values = [];
                    foreach ($value as $element) {
                        $parameter = $parameterPrefix . $counter++;
                        $values[] = ':' . $parameter;
                        $bind[$parameter] = $element;
                    }

                    $values = implode(',', $values);
                    $result[] = "$wrappedIndex IN ($values)";
                } else {
                    $parameter = $parameterPrefix . $counter++;
                    $result[] = "$wrappedIndex = :$parameter";
                    $bind[$parameter] = $value;
                }
            } else {
                if (is_array($value)) {
                    throw new Exception('Where: array-valued statement must be associative.');
                } elseif ($value) {
                    $result[] = $value;
                }
            }
        }

        return ['result' => $result, 'bind' => $bind];
    }

    /**
     * Добавляет условия WHERE
     *
     * @param string|array|Where|\Simflex\Core\DB\Expr $where Условия фильтра
     * @throws Exception
     */
    public function add(string|array|Where|Expr $where): void
    {
        $this->bind = null;
        $this->data[] = new static($where);
    }
}
