<?php
function db_connect() {
    $host = '127.0.0.1';
    $user = 'root';
    $pass = '';
    $db   = 'tienda_express';
    $mysqli = new mysqli($host, $user, $pass, $db);
    if ($mysqli->connect_errno) {
        die('Error de conexión MySQL: ' . $mysqli->connect_error);
    }
    $mysqli->set_charset('utf8mb4');
    return $mysqli;
}
