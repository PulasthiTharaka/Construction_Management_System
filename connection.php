<?php
// Opens the database connection using the settings in config.php.
function connect()
{
    $configFile = __DIR__ . '/config.php';
    if (!file_exists($configFile)) {
        die('Missing config.php: copy config.example.php to config.php and set your database details.');
    }
    $config = require $configFile;

    $link = mysqli_connect($config['host'], $config['username'], $config['password'], $config['database']);
    if (!$link) {
        die('Could not connect: ' . mysqli_connect_error());
    }
    return $link;
}
