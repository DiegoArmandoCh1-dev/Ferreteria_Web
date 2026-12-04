<?php
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$file = __DIR__ . '/..' . ($uri === '/' ? '/index.php' : $uri);

if (file_exists($file) && is_file($file) && pathinfo($file, PATHINFO_EXTENSION) === 'php') {
    chdir(dirname($file));
    require $file;
} else {
    chdir(__DIR__ . '/..');
    require __DIR__ . '/../index.php';
}
