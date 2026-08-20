<?php
require_once __DIR__.'/src/bootstrap.php';
$path=parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH) ?: '/';
$path=rtrim($path,'/') ?: '/';

if ($path==='/' || $path==='/index.php') {
    $subjects=db()->query('SELECT * FROM subjects ORDER BY id')->fetchAll();
    ob_start(); ?>
    <main class="hero-page">
      <section class="hero reveal">
        <div class="hero-copy">
          <span class="kicker">SMA XII • MATEMATIKA</span>
          <h1>Belajar <em>MTK</em><br>jadi lebih seru.</h1>
          <p>Materi ringkas, quiz interaktif, dan progress belajar dalam satu tempat.</p>
          <div class="hero-actions"><a class="primary" href="<?=logged_in()?'/dashboard':'/register'?>">Mulai Belajar <b>→</b></a><a class="secondary" href="#fitur">Lihat Fitur</a></div>
        </div>
        <div class="hero-card" data-tilt>
          <span class="mini-label">YOUR LEARNING</span><strong><?=logged_in()?'Lanjutkan belajar':'Siap mulai?'?></strong>
          <div class="hero-progress"><i style="width:<?=logged_in()?30:0?>%"></i></div>
          <small><?=logged_in()?'Buka dashboard untuk melanjutkan.':'Buat akun gratis dan mulai belajar.'?></small>
          <div class="fake-list"><span>∫ Integral <b>→</b></span><span>ƒ Integral Substitusi <b>→</b></span><span>∂ Integral Parsial <b>→</b></span></div>
        </div>
      </section>
      <section id="fitur" class="features">
        <div class="feature reveal"><span>✦</span><b>Belajar Interaktif</b><p>Materi jelas dan nyaman dipelajari.</p></div>
        <div class="feature reveal"><span>✓</span><b>Quiz Menantang</b><p>Uji pemahaman setelah belajar.</p></div>
        <div class="feature reveal"><span>↗</span><b>Progress Tersimpan</b><p>Lihat perkembanganmu kapan saja.</p></div>
      </section>
    </main>
    <?php $content=ob_get_clean(); layout('Beranda',$content); exit;
}

if ($path==='/register') {
    if (logged_in()) redirect('dashboard');
    $errors=[];
    if ($_SERVER['REQUEST_METHOD']==='POST') {
        $name=trim($_POST['name']??''); $email=trim($_POST['email']??'');
        $pass=$_POST['password']??''; $confirm=$_POST['password_confirmation']??'';
        if ($name==='') $errors[]='Nama wajib diisi.';
        if (!filter_var($email,FILTER_VALIDATE_EMAIL)) $errors[]='Email tidak valid.';
        if (strlen($pass)<8) $errors[]='Password minimal 8 karakter.';
        if ($pass!==$confirm) $errors[]='Konfirmasi password tidak sama.';
        if (!$errors) {
            $st=db()->prepare('SELECT id FROM users WHERE email=?'); $st->execute([$email]);
            if ($st->fetch()) $errors[]='Email sudah terdaftar.';
            else {
                $st=db()->prepare('INSERT INTO users(name,email,password) VALUES(?,?,?)');
                $st->execute([$name,$email,password_hash($pass,PASSWORD_DEFAULT)]);
                flash('success','Akun berhasil dibuat. Silakan login.'); redirect('login');
            }
        }
    }
    ob_start(); ?>
    <main class="auth-page"><div class="auth-shell reveal"><div class="auth-brand"><span>H</span><b>HSMLearn<small>Belajar. Pahami. Taklukkan.</small></b></div><div class="auth-icon">✦</div><h1>Buat Akun</h1><p class="auth-sub">Mulai perjalanan belajar matematika yang lebih seru.</p>
    <?php render_errors($errors); ?><form class="auth-form" method="post">
    <label>Nama<div class="input"><i>◉</i><input name="name" value="<?=e($_POST['name']??'')?>" placeholder="Nama lengkap" required></div></label>
    <label>Email<div class="input"><i>@</i><input type="email" name="email" value="<?=e($_POST['email']??'')?>" placeholder="nama@email.com" required></div></label>
    <label>Password<div class="input"><i>⌑</i><input id="rp" type="password" name="password" placeholder="Minimal 8 karakter" required><button type="button" class="eye" data-target="rp">◉</button></div></label>
    <label>Konfirmasi Password<div class="input"><i>⌑</i><input id="rc" type="password" name="password_confirmation" placeholder="Ulangi password" required><button type="button" class="eye" data-target="rc">◉</button></div></label>
    <button class="auth-submit">Buat Akun <b>→</b></button></form><p class="auth-bottom">Sudah punya akun? <a href="/login">Masuk sekarang</a></p></div></main>
    <?php layout('Daftar',ob_get_clean()); exit;
}

if ($path==='/login') {
    if (logged_in()) redirect('dashboard'); $error=flash('error'); $success=flash('success');
    if ($_SERVER['REQUEST_METHOD']==='POST') {
        $email=trim($_POST['email']??''); $pass=$_POST['password']??'';
        $st=db()->prepare('SELECT * FROM users WHERE email=?'); $st->execute([$email]); $u=$st->fetch();
        if ($u && password_verify($pass,$u['password'])) { $_SESSION['user_id']=$u['id']; $_SESSION['user_name']=$u['name']; redirect('dashboard'); }
        flash('error','Email atau password salah.'); redirect('login');
    }
    ob_start(); ?>
    <main class="auth-page"><div class="auth-shell reveal"><div class="auth-brand"><span>H</span><b>HSMLearn<small>Belajar. Pahami. Taklukkan.</small></b></div><div class="auth-icon">→</div><h1>Selamat Datang</h1><p class="auth-sub">Masuk lagi dan lanjutkan progres belajarmu.</p>
    <?php if($error): ?><div class="alert"><b>Gagal masuk</b><span><?=e($error)?></span></div><?php endif; ?><?php if($success): ?><div class="success">✓ <?=e($success)?></div><?php endif; ?>
    <form class="auth-form" method="post"><label>Email<div class="input"><i>@</i><input type="email" name="email" placeholder="nama@email.com" required></div></label>
    <label>Password<div class="input"><i>⌑</i><input id="lp" type="password" name="password" placeholder="Masukkan password" required><button type="button" class="eye" data-target="lp">◉</button></div></label>
    <button class="auth-submit">Masuk ke HSMLearn <b>→</b></button></form><p class="auth-bottom">Belum punya akun? <a href="/register">Daftar gratis</a></p></div></main>
    <?php layout('Login',ob_get_clean()); exit;
}

if ($path==='/logout') { session_destroy(); header('Location: /'); exit; }

require_login();

if ($path==='/dashboard') {
    $u=current_user();
    $subjects=db()->query('SELECT * FROM subjects ORDER BY id')->fetchAll();
    foreach($subjects as &$s){$st=db()->prepare('SELECT id,title,slug,description FROM materials WHERE subject_id=? ORDER BY id');$st->execute([$s['id']]);$s['materials']=$st->fetchAll();} unset($s);
    $st=db()->prepare('SELECT COUNT(*) FROM progress WHERE user_id=? AND completed=1');$st->execute([$u['id']]);$completed=(int)$st->fetchColumn();
    $st=db()->prepare('SELECT COUNT(*) FROM materials');$total=(int)$st->fetchColumn(); $percentage=$total?round($completed/$total*100):0;
    ob_start(); ?>
    <main class="app-page"><section class="app-hero reveal"><div><span class="kicker">HSMLearn • KELAS XII</span><h1>Halo, <?=e($u['name'])?> 👋</h1><p>Lanjutkan belajar kamu. Sedikit demi sedikit sampai semua materi berhasil kamu taklukkan.</p></div><a class="primary" href="/progress">Lihat Progress →</a></section>
    <section class="dashboard-stats"><article class="stat-card reveal"><span class="label">PROGRESS BELAJAR</span><div class="big-stat"><?=$percentage?><small>%</small></div><div class="bar"><i style="width:<?=$percentage?>%"></i></div><small><?=$completed?> dari <?=$total?> materi selesai</small></article><a class="stat-card reveal stat-link" href="/progress"><span class="stat-icon">✓</span><span class="label">RIWAYAT QUIZ</span><strong>Lihat hasil belajarmu</strong><small>Periksa skor dan aktivitas quiz →</small></a><article class="stat-card reveal"><span class="stat-icon">∑</span><span class="label">FOKUS SEKARANG</span><strong>Matematika XII</strong><small>Materi inti untuk persiapanmu.</small></article></section>
    <div class="section-head reveal"><div><span class="kicker">LEARNING PATH</span><h2>Materi Matematika</h2></div><span class="count"><?=$total?> materi</span></div>
    <section class="subjects"><?php foreach($subjects as $s): ?><div class="subject reveal"><div class="subject-head"><div class="subject-symbol">∫</div><div><span class="badge"><?=e($s['name'])?></span><p><?=e($s['description'])?></p></div></div><div class="material-grid"><?php foreach($s['materials'] as $i=>$m): ?><a class="material-card" href="/material/<?=e($m['slug'])?>"><span class="num"><?=str_pad((string)($i+1),2,'0',STR_PAD_LEFT)?></span><div><h3><?=e($m['title'])?></h3><p><?=e($m['description'])?></p><b>Mulai belajar →</b></div></a><?php endforeach; ?></div></div><?php endforeach; ?></section></main>
    <?php layout('Dashboard',ob_get_clean()); exit;
}

if (preg_match('#^/material/([^/]+)$#',$path,$m)) {
    $slug=$m[1]; $st=db()->prepare('SELECT m.*,s.name subject_name FROM materials m JOIN subjects s ON s.id=m.subject_id WHERE m.slug=?');$st->execute([$slug]);$mat=$st->fetch();
    if(!$mat){
if ($path === '/profile') {
    require_login();
    $uid = (int)$_SESSION['user_id'];
    $u = db()->prepare("SELECT id,name,email,created_at FROM users WHERE id=?");
    $u->execute([$uid]);
    $user = $u->fetch();

    $st = db()->prepare("SELECT COUNT(*) FROM progress WHERE user_id=? AND completed_at IS NOT NULL");
    $st->execute([$uid]); $completed = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COUNT(*) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $quizzes = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COALESCE(AVG(score),0) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $avg = round((float)$st->fetchColumn());

    $total = (int)db()->query("SELECT COUNT(*) FROM materials")->fetchColumn();
    $percent = $total ? round($completed / $total * 100) : 0;

    $achievements = [
        ['icon'=>'🚀','title'=>'First Lesson','desc'=>'Menyelesaikan materi pertama.','ok'=>$completed >= 1],
        ['icon'=>'📝','title'=>'Quiz Starter','desc'=>'Menyelesaikan quiz pertama.','ok'=>$quizzes >= 1],
        ['icon'=>'💯','title'=>'Perfect Score','desc'=>'Mendapat nilai 100 pada quiz.','ok'=>(function() use ($uid) { $q=db()->prepare("SELECT 1 FROM quiz_results WHERE user_id=? AND score=100 LIMIT 1"); $q->execute([$uid]); return (bool)$q->fetchColumn(); })()],
        ['icon'=>'📚','title'=>'Math Explorer','desc'=>'Menyelesaikan 5 materi.','ok'=>$completed >= 5],
        ['icon'=>'🏆','title'=>'Quiz Master','desc'=>'Menyelesaikan 5 quiz.','ok'=>$quizzes >= 5],
        ['icon'=>'🔥','title'=>'Consistent Learner','desc'=>'Mencapai progress belajar 80%.','ok'=>$percent >= 80],
    ];
    ob_start(); ?>
    <main class="app-page">
      <div class="app-hero">
        <div><span class="kicker">PROFILE • HSMLEARN</span><h1>Profil Kamu</h1><p>Ringkasan perjalanan belajar dan pencapaianmu.</p></div>
      </div>
      <section class="profile-grid">
        <div class="card profile-card">
          <div class="profile-avatar"><?=e(strtoupper(substr($user['name'] ?? 'S',0,1)))?></div>
          <h2><?=e($user['name'])?></h2>
          <p class="muted"><?=e($user['email'])?></p>
          <div class="profile-progress"><div class="between"><span>Progress belajar</span><b><?=$percent?>%</b></div><div class="bar"><i style="width:<?=$percent?>%"></i></div></div>
          <div class="profile-stats"><div><b><?=$completed?></b><small>Materi selesai</small></div><div><b><?=$quizzes?></b><small>Quiz</small></div><div><b><?=$avg?>%</b><small>Rata-rata</small></div></div>
        </div>
        <div class="card">
          <span class="kicker">ACHIEVEMENT</span><h2 class="panel-title">Pencapaian</h2>
          <div class="achievement-grid">
          <?php foreach($achievements as $a): ?>
            <div class="achievement <?=$a['ok']?'unlocked':'locked'?>">
              <div class="achievement-icon"><?=e($a['icon'])?></div>
              <div><b><?=e($a['title'])?></b><small><?=e($a['desc'])?></small></div>
              <span><?=$a['ok']?'✓':'🔒'?></span>
            </div>
          <?php endforeach; ?>
          </div>
        </div>
      </section>
    </main>
    <?php layout('Profil',ob_get_clean()); exit;
}

http_response_code(404);layout('Tidak ditemukan','<main class="app-page"><div class="card"><h1>Materi tidak ditemukan</h1><a href="/dashboard">Kembali</a></div></main>');exit;}
    $u=current_user(); $st=db()->prepare('SELECT completed FROM progress WHERE user_id=? AND material_id=?');$st->execute([$u['id'],$mat['id']]);$done=(bool)$st->fetchColumn();
    $st=db()->prepare('SELECT id,title,description FROM quizzes WHERE material_id=? ORDER BY id LIMIT 1');$st->execute([$mat['id']]);$quiz=$st->fetch();
    if($_SERVER['REQUEST_METHOD']==='POST'){ $st=db()->prepare('INSERT INTO progress(user_id,material_id,completed,completed_at) VALUES(?,?,1,NOW()) ON DUPLICATE KEY UPDATE completed=1,completed_at=NOW()');$st->execute([$u['id'],$mat['id']]); redirect('material/'.$slug); }
    ob_start(); ?><main class="app-page"><a class="back" href="/dashboard">← Kembali ke materi</a><section class="material-hero reveal"><span class="kicker"><?=e($mat['subject_name'])?></span><h1><?=e($mat['title'])?></h1><p><?=e($mat['description'])?></p><span class="chip"><?=$done?'✓ Selesai':'Belum dimulai'?></span></section><article class="lesson card reveal"><div class="lesson-body"><?=$mat['content'] ?? '<p>Materi sedang disiapkan.</p>'?></div><div class="lesson-actions"><form method="post"><button class="primary" <?=$done?'disabled':''?>><?=$done?'✓ Materi Selesai':'Tandai Selesai →'?></button></form><?php if($quiz): ?><a class="secondary" href="/quiz/<?=e((string)$quiz['id'])?>">📝 Kerjakan Quiz</a><?php endif; ?></div></article></main><?php layout($mat['title'],ob_get_clean());exit;
}

if ($path==='/quizzes') {
    $st=db()->query('SELECT q.*,m.title material_title,(SELECT COUNT(*) FROM questions x WHERE x.quiz_id=q.id) question_count FROM quizzes q LEFT JOIN materials m ON m.id=q.material_id ORDER BY q.id');
    $quizzes=$st->fetchAll();
    ob_start(); ?><main class="app-page"><section class="app-hero reveal"><div><span class="kicker">CHALLENGE ZONE</span><h1>Quiz Matematika</h1><p>Setelah memahami materi, uji pemahamanmu dengan quiz singkat.</p></div></section><section class="quiz-list"><?php foreach($quizzes as $q): ?><a class="quiz-list-card reveal" href="/quiz/<?=e((string)$q['id'])?>"><div class="quiz-symbol">?</div><div><span class="badge"><?=e($q['material_title'] ?? 'Matematika')?></span><h2><?=e($q['title'])?></h2><p><?=e($q['description'])?></p><small><?=e((string)$q['question_count'])?> soal · Mulai quiz →</small></div></a><?php endforeach; ?></section></main><?php layout('Quiz',ob_get_clean());exit;
}

if ($path==='/history') {
    $u=current_user(); $st=db()->prepare('SELECT r.score,r.created_at,q.title,m.title material_title FROM quiz_results r JOIN quizzes q ON q.id=r.quiz_id LEFT JOIN materials m ON m.id=q.material_id WHERE r.user_id=? ORDER BY r.created_at DESC');$st->execute([$u['id']]);$rows=$st->fetchAll();
    ob_start(); ?><main class="app-page"><section class="app-hero reveal"><div><span class="kicker">LEARNING RECORD</span><h1>Riwayat Quiz</h1><p>Semua hasil quiz yang pernah kamu kerjakan tersimpan di sini.</p></div></section><div class="card reveal history-card"><div class="history-head"><span>Quiz</span><span>Skor</span><span>Waktu</span></div><?php foreach($rows as $r): ?><div class="history-row"><div><b><?=e($r['title'])?></b><small><?=e($r['material_title'] ?? 'Matematika')?></small></div><strong><?=e((string)$r['score'])?>%</strong><small><?=e($r['created_at'])?></small></div><?php endforeach; if(!$rows): ?><div class="empty"><b>Belum ada hasil quiz.</b><p>Yuk kerjakan quiz pertama dari halaman Quiz.</p><a class="primary" href="/quizzes">Lihat Quiz →</a></div><?php endif; ?></div></main><?php layout('Riwayat Quiz',ob_get_clean());exit;
}

if ($path==='/progress') {
    $u=current_user();$st=db()->prepare('SELECT m.title,m.slug,p.completed,p.completed_at FROM progress p JOIN materials m ON m.id=p.material_id WHERE p.user_id=? ORDER BY p.completed_at DESC, m.id');$st->execute([$u['id']]);$rows=$st->fetchAll();
    $st=db()->prepare('SELECT COUNT(*) FROM materials');$st->execute();$total=(int)$st->fetchColumn();$st=db()->prepare('SELECT COUNT(*) FROM progress WHERE user_id=? AND completed=1');$st->execute([$u['id']]);$done=(int)$st->fetchColumn();$pct=$total?round($done/$total*100):0;
    $st=db()->prepare('SELECT COUNT(*) FROM quiz_results WHERE user_id=?');$st->execute([$u['id']]);$quizCount=(int)$st->fetchColumn();
    $st=db()->prepare('SELECT COALESCE(ROUND(AVG(score)),0) FROM quiz_results WHERE user_id=?');$st->execute([$u['id']]);$avg=(int)$st->fetchColumn();
    $st=db()->prepare('SELECT m.title,m.slug FROM materials m LEFT JOIN progress p ON p.material_id=m.id AND p.user_id=? WHERE p.id IS NULL ORDER BY m.id LIMIT 1');$st->execute([$u['id']]);$next=$st->fetch();
    ob_start(); ?><main class="app-page"><section class="app-hero reveal"><div><span class="kicker">YOUR JOURNEY</span><h1>Progress Belajar</h1><p>Setiap materi yang selesai membuat perjalananmu semakin dekat ke 100%.</p></div><?php if($next): ?><a class="primary" href="/material/<?=e($next['slug'])?>">Lanjut Belajar →</a><?php endif; ?></section>
    <section class="progress-overview"><article class="progress-main card reveal"><div class="progress-ring" style="--progress:<?=$pct?>"><div><strong><?=$pct?>%</strong><small>selesai</small></div></div><div class="progress-copy"><span class="label">TOTAL PROGRESS</span><h2><?=$done?> dari <?=$total?> materi</h2><p class="muted"><?= $pct>=100 ? 'Mantap! Semua materi sudah kamu selesaikan.' : 'Lanjutkan satu materi lagi dan tingkatkan progress-mu.' ?></p><div class="bar"><i style="width:<?=$pct?>%"></i></div></div></article>
    <div class="progress-mini-grid"><article class="card mini-stat reveal"><span class="stat-icon">✓</span><span class="label">MATERI SELESAI</span><strong><?=$done?></strong><small>dari <?=$total?> materi</small></article><article class="card mini-stat reveal"><span class="stat-icon">?</span><span class="label">QUIZ DIKERJAKAN</span><strong><?=$quizCount?></strong><small>percobaan tersimpan</small></article><article class="card mini-stat reveal"><span class="stat-icon">★</span><span class="label">RATA-RATA NILAI</span><strong><?=$avg?>%</strong><small>dari semua quiz</small></article></div></section>
    <section class="progress-activity card reveal"><div class="section-head"><div><span class="kicker">ACTIVITY LOG</span><h2>Aktivitas Belajar</h2></div><a class="secondary" href="/quizzes">Latihan Quiz →</a></div><div class="timeline"><?php foreach($rows as $r):?><div class="timeline-row"><i></i><div><b><?=e($r['title'])?></b><small>Selesai<?= $r['completed_at']?' · '.e($r['completed_at']):'' ?></small></div><a href="/material/<?=e($r['slug'])?>">Buka →</a></div><?php endforeach;if(!$rows):?><div class="empty"><b>Perjalananmu belum dimulai.</b><p>Mulai dari materi pertama dan tandai selesai setelah memahaminya.</p><a class="primary" href="/dashboard">Mulai Belajar →</a></div><?php endif;?></div></section></main><?php layout('Progress',ob_get_clean());exit;
}


if (preg_match('#^/quiz/([0-9]+)$#',$path,$mm)) {
    $quizId=(int)$mm[1]; $u=current_user();
    $st=db()->prepare('SELECT * FROM quizzes WHERE id=?');$st->execute([$quizId]);$qz=$st->fetch();
    if(!$qz){
if ($path === '/profile') {
    require_login();
    $uid = (int)$_SESSION['user_id'];
    $u = db()->prepare("SELECT id,name,email,created_at FROM users WHERE id=?");
    $u->execute([$uid]);
    $user = $u->fetch();

    $st = db()->prepare("SELECT COUNT(*) FROM progress WHERE user_id=? AND completed_at IS NOT NULL");
    $st->execute([$uid]); $completed = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COUNT(*) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $quizzes = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COALESCE(AVG(score),0) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $avg = round((float)$st->fetchColumn());

    $total = (int)db()->query("SELECT COUNT(*) FROM materials")->fetchColumn();
    $percent = $total ? round($completed / $total * 100) : 0;

    $achievements = [
        ['icon'=>'🚀','title'=>'First Lesson','desc'=>'Menyelesaikan materi pertama.','ok'=>$completed >= 1],
        ['icon'=>'📝','title'=>'Quiz Starter','desc'=>'Menyelesaikan quiz pertama.','ok'=>$quizzes >= 1],
        ['icon'=>'💯','title'=>'Perfect Score','desc'=>'Mendapat nilai 100 pada quiz.','ok'=>(function() use ($uid) { $q=db()->prepare("SELECT 1 FROM quiz_results WHERE user_id=? AND score=100 LIMIT 1"); $q->execute([$uid]); return (bool)$q->fetchColumn(); })()],
        ['icon'=>'📚','title'=>'Math Explorer','desc'=>'Menyelesaikan 5 materi.','ok'=>$completed >= 5],
        ['icon'=>'🏆','title'=>'Quiz Master','desc'=>'Menyelesaikan 5 quiz.','ok'=>$quizzes >= 5],
        ['icon'=>'🔥','title'=>'Consistent Learner','desc'=>'Mencapai progress belajar 80%.','ok'=>$percent >= 80],
    ];
    ob_start(); ?>
    <main class="app-page">
      <div class="app-hero">
        <div><span class="kicker">PROFILE • HSMLEARN</span><h1>Profil Kamu</h1><p>Ringkasan perjalanan belajar dan pencapaianmu.</p></div>
      </div>
      <section class="profile-grid">
        <div class="card profile-card">
          <div class="profile-avatar"><?=e(strtoupper(substr($user['name'] ?? 'S',0,1)))?></div>
          <h2><?=e($user['name'])?></h2>
          <p class="muted"><?=e($user['email'])?></p>
          <div class="profile-progress"><div class="between"><span>Progress belajar</span><b><?=$percent?>%</b></div><div class="bar"><i style="width:<?=$percent?>%"></i></div></div>
          <div class="profile-stats"><div><b><?=$completed?></b><small>Materi selesai</small></div><div><b><?=$quizzes?></b><small>Quiz</small></div><div><b><?=$avg?>%</b><small>Rata-rata</small></div></div>
        </div>
        <div class="card">
          <span class="kicker">ACHIEVEMENT</span><h2 class="panel-title">Pencapaian</h2>
          <div class="achievement-grid">
          <?php foreach($achievements as $a): ?>
            <div class="achievement <?=$a['ok']?'unlocked':'locked'?>">
              <div class="achievement-icon"><?=e($a['icon'])?></div>
              <div><b><?=e($a['title'])?></b><small><?=e($a['desc'])?></small></div>
              <span><?=$a['ok']?'✓':'🔒'?></span>
            </div>
          <?php endforeach; ?>
          </div>
        </div>
      </section>
    </main>
    <?php layout('Profil',ob_get_clean()); exit;
}

http_response_code(404);layout('Quiz','<main class="app-page"><div class="card"><h1>Quiz tidak ditemukan</h1></div></main>');exit;}
    $st=db()->prepare('SELECT * FROM questions WHERE quiz_id=? ORDER BY id');$st->execute([$quizId]);$qs=$st->fetchAll();
    $score=null;
    if($_SERVER['REQUEST_METHOD']==='POST'){
        $score=0;foreach($qs as $q){if(($_POST['q'][$q['id']]??'')===$q['correct_option'])$score++;}
        $pct=count($qs)?round($score/count($qs)*100):0;
        $st=db()->prepare('INSERT INTO quiz_results(user_id,quiz_id,score) VALUES(?,?,?)');$st->execute([$u['id'],$quizId,$pct]);
        if(!empty($qz['material_id'])){$st=db()->prepare('INSERT INTO progress(user_id,material_id,completed,completed_at) VALUES(?,?,1,NOW()) ON DUPLICATE KEY UPDATE completed=1,completed_at=NOW()');$st->execute([$u['id'],$qz['material_id']]);}
    }
    $questionTotal=count($qs);
    ob_start(); ?>
    <main class="app-page quiz-page"><a class="back" href="/quizzes">← Semua Quiz</a>
    <section class="quiz-hero reveal"><div><span class="kicker">QUIZ INTERAKTIF</span><h1><?=e($qz['title'])?></h1><p><?=e($qz['description'])?></p></div><div class="quiz-meta"><span><b><?=$questionTotal?></b> soal</span><span>⏱ Santai & fokus</span></div></section>
    <?php if($score!==null): $message=$score>=80?'Luar biasa! Pemahamanmu sudah kuat.':($score>=60?'Bagus! Sedikit lagi menuju nilai maksimal.':'Jangan menyerah. Baca ulang materi lalu coba lagi.'); ?><section class="result-card reveal"><div class="result-orb"><strong><?=$pct?>%</strong><small>SKOR</small></div><div class="result-copy"><span class="kicker">QUIZ SELESAI</span><h2><?=$message?></h2><p>Kamu menjawab <b><?=$score?> dari <?=$questionTotal?></b> soal dengan benar. Progress materi juga otomatis diperbarui.</p><div class="result-actions"><a class="primary" href="/quiz/<?=e((string)$quizId)?>">Coba Lagi</a><a class="secondary" href="/progress">Lihat Progress →</a></div></div></section>
    <?php elseif(!$qs): ?><div class="card empty"><b>Soal quiz belum tersedia.</b><p>Materi quiz ini sedang disiapkan.</p></div>
    <?php else: ?><form method="post" class="quiz-form" id="quizForm"><div class="quiz-progress card"><div><span class="label">PROGRESS MENJAWAB</span><strong><span id="answeredCount">0</span>/<?=$questionTotal?></strong></div><div class="bar"><i id="quizProgressBar" style="width:0%"></i></div></div><?php foreach($qs as $i=>$q): ?><fieldset class="card question reveal"><legend><span class="question-number"><?=str_pad((string)($i+1),2,'0',STR_PAD_LEFT)?></span><span>SOAL <?=($i+1)?> DARI <?=$questionTotal?></span></legend><h2><?=e($q['question'])?></h2><div class="options-grid"><?php foreach(['A','B','C','D'] as $o): $key='option_'.strtolower($o); ?><label class="option"><input required type="radio" name="q[<?=$q['id']?>]" value="<?=$o?>"><span class="option-letter"><?=$o?></span><span><?=e($q[$key])?></span></label><?php endforeach;?></div></fieldset><?php endforeach;?><div class="quiz-submit"><p class="muted">Pastikan semua jawaban sudah dipilih sebelum mengirim.</p><button class="primary" type="submit">Kirim Jawaban <b>→</b></button></div></form><?php endif; ?></main>
    <?php layout('Quiz',ob_get_clean());exit;
}


if ($path === '/profile') {
    require_login();
    $uid = (int)$_SESSION['user_id'];
    $u = db()->prepare("SELECT id,name,email,created_at FROM users WHERE id=?");
    $u->execute([$uid]);
    $user = $u->fetch();

    $st = db()->prepare("SELECT COUNT(*) FROM progress WHERE user_id=? AND completed_at IS NOT NULL");
    $st->execute([$uid]); $completed = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COUNT(*) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $quizzes = (int)$st->fetchColumn();
    $st = db()->prepare("SELECT COALESCE(AVG(score),0) FROM quiz_results WHERE user_id=?");
    $st->execute([$uid]); $avg = round((float)$st->fetchColumn());

    $total = (int)db()->query("SELECT COUNT(*) FROM materials")->fetchColumn();
    $percent = $total ? round($completed / $total * 100) : 0;

    $achievements = [
        ['icon'=>'🚀','title'=>'First Lesson','desc'=>'Menyelesaikan materi pertama.','ok'=>$completed >= 1],
        ['icon'=>'📝','title'=>'Quiz Starter','desc'=>'Menyelesaikan quiz pertama.','ok'=>$quizzes >= 1],
        ['icon'=>'💯','title'=>'Perfect Score','desc'=>'Mendapat nilai 100 pada quiz.','ok'=>(function() use ($uid) { $q=db()->prepare("SELECT 1 FROM quiz_results WHERE user_id=? AND score=100 LIMIT 1"); $q->execute([$uid]); return (bool)$q->fetchColumn(); })()],
        ['icon'=>'📚','title'=>'Math Explorer','desc'=>'Menyelesaikan 5 materi.','ok'=>$completed >= 5],
        ['icon'=>'🏆','title'=>'Quiz Master','desc'=>'Menyelesaikan 5 quiz.','ok'=>$quizzes >= 5],
        ['icon'=>'🔥','title'=>'Consistent Learner','desc'=>'Mencapai progress belajar 80%.','ok'=>$percent >= 80],
    ];
    ob_start(); ?>
    <main class="app-page">
      <div class="app-hero">
        <div><span class="kicker">PROFILE • HSMLEARN</span><h1>Profil Kamu</h1><p>Ringkasan perjalanan belajar dan pencapaianmu.</p></div>
      </div>
      <section class="profile-grid">
        <div class="card profile-card">
          <div class="profile-avatar"><?=e(strtoupper(substr($user['name'] ?? 'S',0,1)))?></div>
          <h2><?=e($user['name'])?></h2>
          <p class="muted"><?=e($user['email'])?></p>
          <div class="profile-progress"><div class="between"><span>Progress belajar</span><b><?=$percent?>%</b></div><div class="bar"><i style="width:<?=$percent?>%"></i></div></div>
          <div class="profile-stats"><div><b><?=$completed?></b><small>Materi selesai</small></div><div><b><?=$quizzes?></b><small>Quiz</small></div><div><b><?=$avg?>%</b><small>Rata-rata</small></div></div>
        </div>
        <div class="card">
          <span class="kicker">ACHIEVEMENT</span><h2 class="panel-title">Pencapaian</h2>
          <div class="achievement-grid">
          <?php foreach($achievements as $a): ?>
            <div class="achievement <?=$a['ok']?'unlocked':'locked'?>">
              <div class="achievement-icon"><?=e($a['icon'])?></div>
              <div><b><?=e($a['title'])?></b><small><?=e($a['desc'])?></small></div>
              <span><?=$a['ok']?'✓':'🔒'?></span>
            </div>
          <?php endforeach; ?>
          </div>
        </div>
      </section>
    </main>
    <?php layout('Profil',ob_get_clean()); exit;
}

http_response_code(404);
layout('404','<main class="app-page"><div class="card"><h1>404</h1><p>Halaman tidak ditemukan.</p><a class="primary" href="/">Kembali</a></div></main>');
