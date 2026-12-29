<?php

namespace Simflex\Core\Console;

use Composer\InstalledVersions;
use Simflex\Core\System\Container;
use Simflex\Core\System\ExtensionConfig;

/**
 * Файлы пакетов, изменённые сайтом: ./sf site/override. Копия на сайте заменяет файл пакета и больше не получает его
 * исправлений, поэтому версия пакета и отпечаток исходного файла запоминаются в provider/overrides.json (хранится
 * в репозитории сайта), а --check показывает копии, исходник которых с тех пор изменился
 */
class ConsoleSite extends ConsoleBase
{
    protected const string REGISTRY = 'provider/overrides.json';

    /**
     * Копирует один файл пакета туда, где сайт его заменяет. Существующий файл не перезаписывает
     */
    #[Command('Copy one file of a package to the site to change it there')]
    public function override(
        #[Help('Package: core, catalog, ecom or vendor/name')] string $package = '',
        #[Help('File of the package: Layout/Blocks/Benefits/style.scss, tpl/product.tpl')] string $file = '',
        #[Help('List the copies whose source has changed')] string $check = '0',
        #[Help('Do not copy: the site file already takes the current source into account')] string $accept = '0'
    ): void {
        if ($check !== '0') {
            $this->check();
            return;
        }
        if ($package === '' || $file === '') {
            throw new \InvalidArgumentException('Usage: ./sf site/override <package> <file>, ./sf site/override --check');
        }

        $package = str_contains($package, '/') ? $package : 'simflex/' . $package;
        $file = preg_replace('~^src/~', '', ltrim(str_replace('\\', '/', $file), '/'));
        $source = $this->getSource($package, $file);
        if ($source === null) {
            throw new \InvalidArgumentException("File $file not found in package $package");
        }

        $target = $this->getTarget($package, $file);
        $path = Container::getPaths()->getRoot($target);
        $isAccepted = $accept !== '0';
        if ($isAccepted && !is_file($path)) {
            throw new \RuntimeException("$target does not exist, nothing to accept");
        }
        if (!$isAccepted) {
            if (file_exists($path)) {
                throw new \RuntimeException("$target already exists and is not overwritten");
            }
            if (!is_dir(dirname($path)) && !mkdir(dirname($path), 0777, true) && !is_dir(dirname($path))) {
                throw new \RuntimeException('Cannot create directory of ' . $target);
            }
            if (!copy($source, $path)) {
                throw new \RuntimeException("Cannot create $target");
            }
        }

        $registry = $this->read();
        $registry[$target] = [
            'package' => $package,
            'file' => $file,
            'version' => $this->getVersion($package),
            'hash' => $this->getHash($source),
        ];
        $this->write($registry);
        echo $isAccepted ? 'Accepted: ' : 'Created: ', $target, "\n";
    }

    /**
     * Сверяет исходники копий с запомненными; есть расхождения - исключение, команда завершается с ошибкой (видно CI)
     */
    protected function check(): void
    {
        $changed = 0;
        $registry = $this->read();
        foreach ($registry as $target => $copy) {
            $source = $this->getSource($copy['package'], $copy['file']);
            $status = match (true) {
                !is_file(Container::getPaths()->getRoot($target)) => 'the site file is gone, remove it from ' . static::REGISTRY,
                $source === null => 'the source is removed from the package',
                $this->getHash($source) !== $copy['hash'] => 'the source has changed',
                default => null,
            };
            if ($status === null) {
                continue;
            }

            $changed++;
            echo "$target: $status\n";
            if ($source !== null) {
                echo "  {$copy['package']} {$copy['version']} -> {$this->getVersion($copy['package'])}, source: $source\n";
            }
        }

        if ($changed) {
            throw new \RuntimeException(
                "$changed of " . count($registry) . ' copies need attention. Move the changes to the site file, '
                . 'then run ./sf site/override <package> <file> --accept'
            );
        }
        echo 'All copies are up to date: ', count($registry), "\n";
    }

    /**
     * Полный путь файла пакета (от его src/); null - пакета или файла нет либо путь ведёт за пределы src/
     */
    protected function getSource(string $package, string $file): ?string
    {
        if (!InstalledVersions::isInstalled($package)) {
            throw new \InvalidArgumentException("Package $package is not installed");
        }
        $root = realpath(InstalledVersions::getInstallPath($package) . '/src');
        $source = $root === false ? false : realpath($root . '/' . $file);

        return $source !== false && is_file($source) && str_starts_with($source, $root . DIRECTORY_SEPARATOR) ? $source : null;
    }

    /**
     * Где сайт заменяет этот файл, путь от корня сайта
     */
    protected function getTarget(string $package, string $file): string
    {
        // путь без ./ и ../: по нему ищет файлы сайта и сам пакет
        $isPlain = !array_intersect(explode('/', $file), ['', '.', '..']);
        $isCode = str_ends_with($file, '.php') && basename($file) !== 'data.php';
        if ($isPlain && !$isCode) {
            if (preg_match('~^Layout/(Components|Blocks)/~', $file)) {
                return $file;
            }
            // script.js и components.scss сайта подключаются вместе с файлами ядра, а не вместо них
            if (
                $package === 'simflex/core'
                && preg_match('~^(Layout/assetsGlobal/(?!components\.scss$).+\.scss$|Extensions/Content/tpl/)~', $file)
            ) {
                return $file;
            }
            $name = basename($package);
            if (str_starts_with($file, 'tpl/') && in_array($name, array_column(ExtensionConfig::getAll(), 'name'), true)) {
                return 'Extensions/' . ucfirst($name) . '/' . $file;
            }
        }

        throw new \InvalidArgumentException(
            "$file cannot be replaced by a file. Replaceable: files of Layout/Components and Layout/Blocks except classes, "
            . 'tpl of an extension, scss of Layout/assetsGlobal and Extensions/Content/tpl of the core'
        );
    }

    /**
     * Отпечаток содержимого без разницы в переводах строк: git на Windows и Linux выдаёт их разными
     */
    protected function getHash(string $file): string
    {
        return hash('sha256', str_replace("\r\n", "\n", (string)file_get_contents($file)));
    }

    protected function getVersion(string $package): string
    {
        return (string)InstalledVersions::getPrettyVersion($package);
    }

    /**
     * @return array<string, array{package: string, file: string, version: string, hash: string}> файл сайта => исходник
     */
    protected function read(): array
    {
        $file = Container::getPaths()->getRoot(static::REGISTRY);

        return is_file($file) ? json_decode((string)file_get_contents($file), true, flags: JSON_THROW_ON_ERROR) : [];
    }

    protected function write(array $registry): void
    {
        ksort($registry);
        $json = json_encode($registry, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR);
        if (file_put_contents(Container::getPaths()->getRoot(static::REGISTRY), $json . "\n") === false) {
            throw new \RuntimeException('Cannot write ' . static::REGISTRY);
        }
    }
}
