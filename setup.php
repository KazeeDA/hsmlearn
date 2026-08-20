<?php
declare(strict_types=1);
require_once __DIR__.'/src/config.php';
try {
    $server = new PDO('mysql:host='.DB_HOST.';port='.DB_PORT.';charset=utf8mb4', DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION
    ]);
    $server->exec("CREATE DATABASE IF NOT EXISTS `".DB_NAME."` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
    $pdo=db();
    $sql=file_get_contents(__DIR__.'/database/setup.sql');
    $sql=preg_replace('/CREATE DATABASE.*?;\s*/is','',$sql);
    $sql=preg_replace('/CREATE USER.*?;\s*/is','',$sql);
    $sql=preg_replace('/GRANT ALL.*?;\s*/is','',$sql);
    $sql=preg_replace('/FLUSH PRIVILEGES;\s*/is','',$sql);
    $sql=preg_replace('/USE\s+hsml_earn_full;\s*/i','',$sql);
    foreach(array_filter(array_map('trim',preg_split('/;\s*(?:\r?\n|$)/',$sql))) as $stmt) { if($stmt) $pdo->exec($stmt); }
    $st=$pdo->prepare('INSERT INTO users(name,email,password) VALUES(?,?,?) ON DUPLICATE KEY UPDATE name=VALUES(name)');
    $st->execute(['Demo Student','demo@hsmlearn.test',password_hash('password123',PASSWORD_DEFAULT)]);
    echo "HSMLearn siap. Demo: demo@hsmlearn.test / password123\n";
} catch(Throwable $e) { fwrite(STDERR,"Setup gagal: ".$e->getMessage()."\n"); exit(1); }
