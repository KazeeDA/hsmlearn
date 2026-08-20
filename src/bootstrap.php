<?php
declare(strict_types=1);
session_start();
require_once __DIR__.'/config.php';

function e(?string $v): string { return htmlspecialchars($v ?? '', ENT_QUOTES, 'UTF-8'); }
function url(string $path=''): string { return '/'.ltrim($path,'/'); }
function logged_in(): bool { return isset($_SESSION['user_id']); }
function require_login(): void { if (!logged_in()) { header('Location: /login'); exit; } }
function redirect(string $path): never { header('Location: '.url($path)); exit; }

function current_user(): ?array {
    if (!logged_in()) return null;
    static $u = null;
    if ($u !== null) return $u;
    $st=db()->prepare('SELECT id,name,email FROM users WHERE id=?');
    $st->execute([$_SESSION['user_id']]);
    return $u=$st->fetch() ?: null;
}
function flash(string $key, ?string $value=null): ?string {
    if ($value !== null) { $_SESSION['_flash'][$key]=$value; return null; }
    $v=$_SESSION['_flash'][$key]??null; unset($_SESSION['_flash'][$key]); return $v;
}
function layout(string $title, string $content): void {
    $user=current_user();
    ?><!doctype html>
<html lang="id"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#08080b">
<title><?=e($title)?> · HSMLearn</title>
<link rel="stylesheet" href="/css/app.css">
</head><body>
<div class="ambient ambient-a"></div><div class="ambient ambient-b"></div>
<header class="topbar"><a class="brand" href="/"><span>HSM</span>Learn</a>
<nav>
<?php if($user): ?>
<a href="/dashboard">Dashboard</a><a href="/quizzes">Quiz</a><a href="/progress">Progress</a><a href="/history">Riwayat</a><a href="/profile">Profil</a><a href="/logout">Logout</a>
<?php else: ?><a href="/login">Login</a><a class="nav-cta" href="/register">Daftar</a><?php endif; ?>
</nav></header>
<?=$content?>
<script src="/js/app.js"></script>
</body></html><?php
}
function render_errors(array $errors): void {
    if (!$errors) return;
    echo '<div class="alert"><b>Ups, cek lagi.</b>';
    foreach($errors as $x) echo '<span>'.e($x).'</span>';
    echo '</div>';
}
