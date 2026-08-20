<?php
// Salin menjadi config.php lalu isi sesuai database hosting.
const DB_HOST = 'sql300.infinityfree.com';
const DB_PORT = '3306';
const DB_NAME = 'if0_42684990_Database';
const DB_USER = 'if0_42684990';
const DB_PASS = 'zamiok17';
function db(): PDO {
    static $pdo = null;
    if ($pdo instanceof PDO) return $pdo;
    $dsn='mysql:host='.DB_HOST.';port='.DB_PORT.';dbname='.DB_NAME.';charset=utf8mb4';
    $pdo=new PDO($dsn,DB_USER,DB_PASS,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]);
    return $pdo;
}
