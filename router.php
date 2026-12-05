<?php
// Router for PHP's built-in server.
// Usage: php -S 127.0.0.1:8000 router.php
//
// It mirrors the extensionless-URL rewrite in .htaccess, e.g. /login -> login.php.

$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$path = __DIR__ . $uri;

// Serve existing static files as-is.
if ($uri !== '/' && is_file($path)) {
    return false;
}

// Serve directories that contain an index.php as-is.
if (is_dir($path) && is_file(rtrim($path, '/') . '/index.php')) {
    return false;
}

// Map extensionless URLs to .php files (mirrors .htaccess).
$php = rtrim($path, '/') . '.php';
if (is_file($php)) {
    $_SERVER['SCRIPT_FILENAME'] = $php;
    $_SERVER['SCRIPT_NAME'] = rtrim($uri, '/') . '.php';
    require $php;
    return true;
}

// Default to index.php for the root.
if ($uri === '/' && is_file(__DIR__ . '/index.php')) {
    require __DIR__ . '/index.php';
    return true;
}

http_response_code(404);
echo 'Not Found';
