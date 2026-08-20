CREATE DATABASE IF NOT EXISTS hsml_earn_full CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'hsml'@'localhost' IDENTIFIED BY 'hsml123';
CREATE USER IF NOT EXISTS 'hsml'@'127.0.0.1' IDENTIFIED BY 'hsml123';
GRANT ALL PRIVILEGES ON hsml_earn_full.* TO 'hsml'@'localhost';
GRANT ALL PRIVILEGES ON hsml_earn_full.* TO 'hsml'@'127.0.0.1';
FLUSH PRIVILEGES;
USE hsml_earn_full;

CREATE TABLE IF NOT EXISTS users(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS subjects(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 description TEXT,
 color VARCHAR(30) DEFAULT 'red'
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS materials(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 subject_id INT UNSIGNED NOT NULL,
 title VARCHAR(180) NOT NULL,
 slug VARCHAR(190) NOT NULL UNIQUE,
 description TEXT,
 content LONGTEXT,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(subject_id) REFERENCES subjects(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS progress(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT UNSIGNED NOT NULL,
 material_id INT UNSIGNED NOT NULL,
 completed TINYINT(1) NOT NULL DEFAULT 0,
 completed_at DATETIME NULL,
 UNIQUE KEY uq_progress(user_id,material_id),
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 FOREIGN KEY(material_id) REFERENCES materials(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS quizzes(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 material_id INT UNSIGNED NULL,
 title VARCHAR(180) NOT NULL,
 description TEXT,
 FOREIGN KEY(material_id) REFERENCES materials(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS questions(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 quiz_id INT UNSIGNED NOT NULL,
 question TEXT NOT NULL,
 option_a TEXT NOT NULL,
 option_b TEXT NOT NULL,
 option_c TEXT NOT NULL,
 option_d TEXT NOT NULL,
 correct_option CHAR(1) NOT NULL,
 FOREIGN KEY(quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS quiz_results(
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT UNSIGNED NOT NULL,
 quiz_id INT UNSIGNED NOT NULL,
 score INT NOT NULL DEFAULT 0,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,
 FOREIGN KEY(quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO subjects(id,name,description,color) VALUES
(1,'Matematika','Materi inti Matematika SMA Kelas XII dengan penjelasan singkat, contoh, dan latihan.','red')
ON DUPLICATE KEY UPDATE name=VALUES(name),description=VALUES(description);

INSERT INTO materials(subject_id,title,slug,description,content) VALUES
(1,'Integral Dasar','integral-dasar','Memahami integral tak tentu sebagai kebalikan dari turunan dan menggunakan aturan dasar integral.','<div class="lesson-section"><span class="lesson-label">01 • KONSEP INTI</span><h2>Apa itu integral?</h2><p>Integral tak tentu dapat dipahami sebagai proses mencari fungsi yang turunannya sama dengan fungsi yang diberikan. Karena turunan sebuah konstanta adalah nol, hasil integral tak tentu selalu memiliki konstanta <b>+ C</b>.</p><div class="formula">∫ f(x) dx = F(x) + C &nbsp; jika &nbsp; F′(x) = f(x)</div></div>
<div class="lesson-section"><span class="lesson-label">02 • ATURAN DASAR</span><h2>Rumus yang perlu dikuasai</h2><ul><li>∫ xⁿ dx = xⁿ⁺¹/(n+1) + C, untuk n ≠ −1.</li><li>∫ k dx = kx + C.</li><li>Konstanta dapat dikeluarkan dari integral.</li><li>Integral penjumlahan dapat dikerjakan per suku.</li></ul></div>
<div class="lesson-section"><span class="lesson-label">03 • CONTOH</span><h2>∫(3x² − 4x + 2) dx</h2><p>Kerjakan setiap suku:</p><div class="steps"><div><b>1</b> ∫3x² dx = x³</div><div><b>2</b> ∫−4x dx = −2x²</div><div><b>3</b> ∫2 dx = 2x</div></div><div class="formula">Jadi, hasilnya adalah x³ − 2x² + 2x + C.</div></div>
<div class="lesson-section"><span class="lesson-label">04 • TIPS</span><h2>Jangan lupa + C</h2><p>Untuk integral <b>tak tentu</b>, selalu tambahkan <b>+ C</b>. Setelah mendapatkan jawaban, kamu bisa mengecek dengan menurunkannya kembali.</p></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Hitung ∫5x⁴ dx.</li><li>Hitung ∫(6x − 3) dx.</li><li>Jika F′(x) = 2x, tentukan F(x).</li></ol><p class="hint">Petunjuk: naikkan pangkat satu tingkat, lalu bagi dengan pangkat baru.</p></div>'),
(1,'Integral Tentu','integral-tentu','Menghitung nilai integral pada interval tertentu dan memahami hubungan integral dengan luas.','<div class="lesson-section"><span class="lesson-label">01 • KONSEP INTI</span><h2>Integral dengan batas</h2><p>Integral tentu memiliki batas bawah <b>a</b> dan batas atas <b>b</b>. Hasilnya berupa sebuah nilai, bukan keluarga fungsi.</p><div class="formula">∫ₐᵇ f(x) dx = F(b) − F(a)</div><p>dengan F′(x) = f(x).</p></div>
<div class="lesson-section"><span class="lesson-label">02 • CONTOH</span><h2>Hitung ∫₀² x² dx</h2><div class="steps"><div><b>1</b> Cari antiturunan: F(x) = x³/3.</div><div><b>2</b> Substitusi batas atas: F(2) = 8/3.</div><div><b>3</b> Substitusi batas bawah: F(0) = 0.</div></div><div class="formula">Hasil = 8/3 − 0 = 8/3.</div></div>
<div class="lesson-section"><span class="lesson-label">03 • SIFAT</span><h2>Hal yang perlu diingat</h2><ul><li>Jika batas bawah dan atas sama, hasilnya 0.</li><li>Membalik batas membuat tanda hasil berubah.</li><li>Interval dapat dipecah menjadi beberapa bagian.</li></ul></div>
<div class="lesson-section"><span class="lesson-label">04 • HUBUNGAN DENGAN LUAS</span><h2>Integral sebagai akumulasi</h2><p>Jika fungsi berada di atas sumbu-x pada suatu interval, integral tentu dapat menyatakan luas daerah di bawah kurva. Jika fungsi berada di bawah sumbu-x, nilai integral dapat bernilai negatif.</p></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Hitung ∫₁³ 2x dx.</li><li>Hitung ∫₀¹ (3x² + 1) dx.</li><li>Apa yang terjadi jika batas integral dibalik?</li></ol></div>'),
(1,'Integral Substitusi','integral-substitusi','Mengubah integral yang rumit menjadi bentuk sederhana dengan mengganti bagian tertentu menggunakan variabel baru.','<div class="lesson-section"><span class="lesson-label">01 • KAPAN DIGUNAKAN?</span><h2>Kenali pola fungsi dan turunannya</h2><p>Substitusi cocok digunakan ketika sebuah fungsi <b>g(x)</b> muncul bersama turunannya <b>g′(x)</b>. Kita mengganti g(x) dengan variabel baru, biasanya <b>u</b>.</p><div class="formula">u = g(x) &nbsp; → &nbsp; du = g′(x) dx</div></div>
<div class="lesson-section"><span class="lesson-label">02 • CONTOH</span><h2>∫2x(x² + 1)³ dx</h2><div class="steps"><div><b>1</b> Ambil u = x² + 1.</div><div><b>2</b> Maka du = 2x dx.</div><div><b>3</b> Integral menjadi ∫u³ du.</div><div><b>4</b> Hasilnya u⁴/4 + C.</div><div><b>5</b> Kembalikan u: (x² + 1)⁴/4 + C.</div></div></div>
<div class="lesson-section"><span class="lesson-label">03 • POLA CEPAT</span><h2>Checklist substitusi</h2><ul><li>Tentukan bagian dalam yang paling “natural” menjadi u.</li><li>Turunkan u untuk memperoleh du.</li><li>Pastikan faktor yang tersisa dapat diubah menjadi du.</li><li>Setelah selesai, kembalikan u ke bentuk x.</li></ul></div>
<div class="lesson-section exercise"><span class="lesson-label">04 • LATIHAN MANDIRI</span><ol><li>Hitung ∫6x(x² + 4)² dx.</li><li>Tentukan substitusi yang tepat untuk ∫cos x · (sin x)⁴ dx.</li><li>Jelaskan mengapa du penting dalam metode substitusi.</li></ol></div>'),
(1,'Integral Parsial','integral-parsial','Menyelesaikan integral hasil kali dua fungsi dengan menggunakan rumus integral parsial.','<div class="lesson-section"><span class="lesson-label">01 • RUMUS UTAMA</span><h2>Integral parsial</h2><div class="formula">∫u dv = uv − ∫v du</div><p>Metode ini sangat berguna ketika integran berupa hasil kali dua fungsi, misalnya <b>x·eˣ</b>, <b>x·sin x</b>, atau <b>x·ln x</b>.</p></div>
<div class="lesson-section"><span class="lesson-label">02 • MEMILIH u</span><h2>Pilih bagian yang mudah diturunkan</h2><p>Secara umum, pilih bagian yang setelah diturunkan menjadi lebih sederhana sebagai <b>u</b>. Bagian yang mudah diintegralkan dipilih sebagai <b>dv</b>.</p><div class="tip-box"><b>Tips:</b> Untuk soal sederhana, fungsi aljabar seperti x sering cocok menjadi u, sedangkan eˣ atau sin x sering cocok menjadi dv.</div></div>
<div class="lesson-section"><span class="lesson-label">03 • CONTOH</span><h2>∫x eˣ dx</h2><div class="steps"><div><b>1</b> u = x → du = dx.</div><div><b>2</b> dv = eˣ dx → v = eˣ.</div><div><b>3</b> Gunakan rumus: xeˣ − ∫eˣ dx.</div><div><b>4</b> Hasil: xeˣ − eˣ + C = eˣ(x − 1) + C.</div></div></div>
<div class="lesson-section exercise"><span class="lesson-label">04 • LATIHAN MANDIRI</span><ol><li>Hitung ∫x sin x dx.</li><li>Tentukan u dan dv pada ∫x cos x dx.</li><li>Apa alasan fungsi aljabar sering dipilih sebagai u?</li></ol></div>'),
(1,'Luas Daerah dengan Integral','luas-daerah-integral','Menggunakan integral untuk menentukan luas daerah di bawah satu kurva atau di antara dua kurva.','<div class="lesson-section"><span class="lesson-label">01 • IDE DASAR</span><h2>Luas di bawah kurva</h2><p>Jika f(x) ≥ 0 pada interval [a,b], luas daerah di bawah kurva dapat dihitung dengan:</p><div class="formula">A = ∫ₐᵇ f(x) dx</div></div>
<div class="lesson-section"><span class="lesson-label">02 • DUA KURVA</span><h2>Kurva atas dikurangi kurva bawah</h2><p>Jika terdapat dua fungsi pada interval yang sama, luas biasanya dihitung dengan:</p><div class="formula">A = ∫ₐᵇ [f(x) − g(x)] dx</div><p>Pastikan f(x) adalah kurva yang berada di atas g(x) pada interval tersebut.</p></div>
<div class="lesson-section"><span class="lesson-label">03 • LANGKAH</span><h2>Urutan pengerjaan</h2><div class="steps"><div><b>1</b> Cari titik potong jika batas belum diberikan.</div><div><b>2</b> Tentukan kurva atas dan kurva bawah.</div><div><b>3</b> Bentuk integral selisih.</div><div><b>4</b> Cari antiturunan dan substitusi batas.</div></div></div>
<div class="lesson-section"><span class="lesson-label">04 • CONTOH</span><h2>Luas di bawah y = x dari 0 sampai 1</h2><div class="formula">A = ∫₀¹ x dx = [x²/2]₀¹ = 1/2</div></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Hitung luas di bawah y=x² pada 0≤x≤2.</li><li>Jika dua kurva berpotongan, mengapa titik potong penting?</li><li>Bagaimana menentukan kurva atas dan bawah?</li></ol></div>'),
(1,'Volume Benda Putar','volume-benda-putar','Menghitung volume benda yang terbentuk ketika suatu daerah diputar terhadap sebuah sumbu.','<div class="lesson-section"><span class="lesson-label">01 • METODE CAKRAM</span><h2>Memutar daerah terhadap sumbu-x</h2><p>Jika jari-jari cakram adalah f(x), volume dapat dihitung dengan:</p><div class="formula">V = π ∫ₐᵇ [f(x)]² dx</div></div>
<div class="lesson-section"><span class="lesson-label">02 • CONTOH</span><h2>y = x, 0≤x≤2</h2><p>Daerah diputar terhadap sumbu-x. Jari-jari setiap cakram adalah x.</p><div class="steps"><div><b>1</b> Tulis V = π∫₀²x² dx.</div><div><b>2</b> Antiturunan x² adalah x³/3.</div><div><b>3</b> Substitusi batas: π(8/3).</div></div><div class="formula">V = 8π/3</div></div>
<div class="lesson-section"><span class="lesson-label">03 • CHECKLIST</span><h2>Sebelum menghitung</h2><ul><li>Tentukan sumbu putar.</li><li>Tentukan jari-jari.</li><li>Tentukan interval.</li><li>Kuadratkan jari-jari pada metode cakram.</li><li>Jangan lupa faktor π.</li></ul></div>
<div class="lesson-section exercise"><span class="lesson-label">04 • LATIHAN MANDIRI</span><ol><li>Hitung volume daerah y=2x pada 0≤x≤1 yang diputar terhadap sumbu-x.</li><li>Apa yang menjadi jari-jari cakram?</li><li>Mengapa jari-jari harus dikuadratkan?</li></ol></div>'),
(1,'Statistika dan Ukuran Penyebaran','statistika','Memahami mean, median, modus, dan jangkauan sebagai cara membaca dan merangkum data.','<div class="lesson-section"><span class="lesson-label">01 • UKURAN PEMUSATAN</span><h2>Mean, median, dan modus</h2><ul><li><b>Mean</b>: jumlah semua data dibagi banyak data.</li><li><b>Median</b>: nilai tengah setelah data diurutkan.</li><li><b>Modus</b>: nilai yang paling sering muncul.</li></ul></div>
<div class="lesson-section"><span class="lesson-label">02 • CONTOH</span><h2>Data: 2, 4, 4, 5, 7</h2><div class="steps"><div><b>Mean</b> = 22/5 = 4,4.</div><div><b>Median</b> = 4 karena data sudah terurut dan 4 berada di tengah.</div><div><b>Modus</b> = 4 karena muncul paling banyak.</div><div><b>Range</b> = 7 − 2 = 5.</div></div></div>
<div class="lesson-section"><span class="lesson-label">03 • MEDIAN DATA GENAP</span><h2>Jangan lupa dua nilai tengah</h2><p>Jika jumlah data genap, median adalah rata-rata dari dua data yang berada di tengah setelah data diurutkan.</p><div class="formula">Median = (data tengah 1 + data tengah 2) / 2</div></div>
<div class="lesson-section exercise"><span class="lesson-label">04 • LATIHAN MANDIRI</span><ol><li>Tentukan mean, median, dan modus dari 3, 5, 5, 6, 8, 9.</li><li>Tentukan range dari data tersebut.</li><li>Mengapa data harus diurutkan sebelum mencari median?</li></ol></div>'),
(1,'Peluang dan Kaidah Pencacahan','peluang','Menghitung banyak kemungkinan, permutasi, kombinasi, dan peluang kejadian sederhana.','<div class="lesson-section"><span class="lesson-label">01 • KAIDAH PERKALIAN</span><h2>Menghitung banyak pilihan</h2><p>Jika tahap pertama memiliki m pilihan dan tahap kedua memiliki n pilihan, total cara adalah:</p><div class="formula">m × n</div><p>Contoh: 3 pilihan baju dan 4 pilihan celana menghasilkan 3×4 = 12 kombinasi pakaian.</p></div>
<div class="lesson-section"><span class="lesson-label">02 • PERMUTASI</span><h2>Urutan penting</h2><div class="formula">P(n,r) = n! / (n−r)!</div><p>Gunakan permutasi ketika susunan atau urutan objek memengaruhi hasil.</p></div>
<div class="lesson-section"><span class="lesson-label">03 • KOMBINASI</span><h2>Urutan tidak penting</h2><div class="formula">C(n,r) = n! / [r!(n−r)!]</div><p>Gunakan kombinasi ketika kita hanya memilih anggota kelompok dan urutannya tidak diperhatikan.</p></div>
<div class="lesson-section"><span class="lesson-label">04 • PELUANG</span><h2>Kejadian dengan hasil sama mungkin</h2><div class="formula">P(A) = n(A) / n(S)</div><p>n(A) adalah banyak hasil yang mendukung kejadian A, sedangkan n(S) adalah banyak hasil pada ruang sampel.</p></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Jika ada 4 pilihan makanan dan 3 minuman, berapa pasangan yang mungkin?</li><li>Kapan kita menggunakan permutasi?</li><li>Hitung 5!.</li></ol></div>'),
(1,'Transformasi Geometri','transformasi-geometri','Memahami translasi, refleksi, rotasi, dan dilatasi pada titik atau bangun di bidang koordinat.','<div class="lesson-section"><span class="lesson-label">01 • EMPAT TRANSFORMASI</span><h2>Kenali jenisnya</h2><ul><li><b>Translasi</b> memindahkan objek dengan vektor.</li><li><b>Refleksi</b> mencerminkan objek terhadap garis tertentu.</li><li><b>Rotasi</b> memutar objek terhadap pusat dan sudut tertentu.</li><li><b>Dilatasi</b> mengubah ukuran dengan faktor skala.</li></ul></div>
<div class="lesson-section"><span class="lesson-label">02 • CONTOH TRANSLASI</span><h2>Titik (2,−1) ditranslasi oleh (3,4)</h2><div class="formula">(x,y) → (x+3, y+4)</div><p>Maka (2,−1) → (5,3).</p></div>
<div class="lesson-section"><span class="lesson-label">03 • REFLEKSI SEDERHANA</span><h2>Terhadap sumbu</h2><p>Refleksi terhadap sumbu-x mengubah (x,y) menjadi (x,−y). Refleksi terhadap sumbu-y mengubah (x,y) menjadi (−x,y).</p></div>
<div class="lesson-section"><span class="lesson-label">04 • TIPS</span><h2>Tulis aturan sebelum menghitung</h2><p>Kesalahan transformasi sering terjadi karena tanda negatif tertukar. Tuliskan aturan koordinat terlebih dahulu, lalu masukkan titik satu per satu.</p></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Translasikan (−2,5) dengan vektor (4,−3).</li><li>Refleksikan (3,−2) terhadap sumbu-x.</li><li>Apa perbedaan utama translasi dan dilatasi?</li></ol></div>'),
(1,'Matriks dan Operasi Dasar','matriks','Memahami bentuk matriks, penjumlahan, perkalian, dan determinan matriks 2×2.','<div class="lesson-section"><span class="lesson-label">01 • PENGERTIAN</span><h2>Apa itu matriks?</h2><p>Matriks adalah susunan bilangan dalam baris dan kolom. Ordo matriks ditulis sebagai banyak baris × banyak kolom.</p><div class="formula">A = [[a,b],[c,d]] &nbsp; → &nbsp; ordo 2×2</div></div>
<div class="lesson-section"><span class="lesson-label">02 • PENJUMLAHAN</span><h2>Ordo harus sama</h2><p>Dua matriks dapat dijumlahkan jika memiliki ordo yang sama. Setiap elemen dijumlahkan dengan elemen pada posisi yang sama.</p></div>
<div class="lesson-section"><span class="lesson-label">03 • PERKALIAN</span><h2>Gunakan pola baris × kolom</h2><p>Perkalian AB dapat dilakukan jika banyak kolom A sama dengan banyak baris B. Setiap elemen hasil diperoleh dari perkalian baris dengan kolom.</p></div>
<div class="lesson-section"><span class="lesson-label">04 • DETERMINAN 2×2</span><h2>Rumus cepat</h2><div class="formula">Jika A=[[a,b],[c,d]], maka det(A)=ad−bc.</div><p>Contoh: A=[[2,1],[3,4]] → det(A)=2·4−1·3=5.</p></div>
<div class="lesson-section exercise"><span class="lesson-label">05 • LATIHAN MANDIRI</span><ol><li>Tentukan ordo matriks dengan 3 baris dan 2 kolom.</li><li>Hitung determinan [[5,2],[1,3]].</li><li>Kapan dua matriks dapat dijumlahkan?</li></ol></div>')
ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),content=VALUES(content);
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Integral Dasar','Uji pemahaman aturan dasar integral.' FROM materials WHERE slug='integral-dasar' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Integral Dasar');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Integral Tentu','Latihan menghitung integral dengan batas.' FROM materials WHERE slug='integral-tentu' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Integral Tentu');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Integral Substitusi','Pilih substitusi yang tepat dan hitung hasilnya.' FROM materials WHERE slug='integral-substitusi' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Integral Substitusi');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Integral Parsial','Latihan penggunaan rumus integral parsial.' FROM materials WHERE slug='integral-parsial' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Integral Parsial');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Luas Daerah','Tentukan konsep luas dengan integral.' FROM materials WHERE slug='luas-daerah-integral' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Luas Daerah');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Volume Benda Putar','Latihan metode cakram sederhana.' FROM materials WHERE slug='volume-benda-putar' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Volume Benda Putar');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Statistika','Uji pemahaman ukuran pemusatan dan penyebaran.' FROM materials WHERE slug='statistika' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Statistika');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Peluang','Latihan kaidah pencacahan dan peluang.' FROM materials WHERE slug='peluang' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Peluang');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Transformasi','Uji translasi dan transformasi koordinat.' FROM materials WHERE slug='transformasi-geometri' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Transformasi');
INSERT INTO quizzes(material_id,title,description) SELECT id,'Quiz Matriks','Latihan operasi dan determinan matriks.' FROM materials WHERE slug='matriks' AND NOT EXISTS(SELECT 1 FROM quizzes WHERE title='Quiz Matriks');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Antiturunan dari 3x² adalah ...','x³+C','3x³+C','x²+C','6x+C','A' FROM quizzes q WHERE q.title='Quiz Integral Dasar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Hasil ∫2x dx adalah ...','2x²+C','x²+C','x+C','x³+C','B' FROM quizzes q WHERE q.title='Quiz Integral Dasar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Hasil ∫2x%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Konstanta pada integral tak tentu ditulis ...','A','K','C','0','C' FROM quizzes q WHERE q.title='Quiz Integral Dasar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Konstanta%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫x dx sama dengan ...','x+C','x²+C','x²/2+C','2x+C','C' FROM quizzes q WHERE q.title='Quiz Integral Dasar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '∫x dx%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika F''(x)=f(x), maka ∫f(x)dx adalah ...','F(x)+C','f(x)+C','F''(x)','xF(x)','A' FROM quizzes q WHERE q.title='Quiz Integral Dasar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika F%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫₀² x dx = ...','1','2','3','4','B' FROM quizzes q WHERE q.title='Quiz Integral Tentu' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫₀¹ 3x² dx = ...','1','2','3','4','A' FROM quizzes q WHERE q.title='Quiz Integral Tentu' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '∫₀¹%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Integral tentu dihitung dengan ...','F(a)+F(b)','F(b)−F(a)','F(a)−F(b)','F(a)F(b)','B' FROM quizzes q WHERE q.title='Quiz Integral Tentu' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Integral tentu%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika batas bawah dan atas sama, hasil integral adalah ...','1','−1','0','Tidak ada','C' FROM quizzes q WHERE q.title='Quiz Integral Tentu' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika batas%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫₁² 2x dx = ...','2','3','4','5','C' FROM quizzes q WHERE q.title='Quiz Integral Tentu' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '∫₁²%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Untuk ∫2x(x²+1)³ dx, substitusi yang tepat adalah ...','u=2x','u=x²+1','u=x³','u=(x²+1)³','B' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Untuk ∫2x%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika u=x²+1, maka du = ...','dx','x dx','2x dx','x² dx','C' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika u%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Hasil ∫2x(x²+1)³ dx adalah ...','(x²+1)⁴/4+C','(x²+1)³/3+C','4(x²+1)+C','x⁴+C','A' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Hasil%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Tujuan substitusi adalah ...','Membuat integral lebih sederhana','Menghapus dx','Mengubah integral menjadi turunan','Menghilangkan konstanta','A' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Tujuan%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Setelah integral dalam u selesai, langkah terakhir adalah ...','Membagi dengan u','Mengganti u kembali ke x','Menghapus C','Mengubah tanda','B' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Setelah%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Rumus integral parsial adalah ...','uv+∫vdu','uv−∫vdu','u/v','u+v','B' FROM quizzes q WHERE q.title='Quiz Integral Parsial' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Untuk ∫x e^x dx, pilihan u yang umum adalah ...','e^x','x','dx','1','B' FROM quizzes q WHERE q.title='Quiz Integral Parsial' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Untuk%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika u=x, maka du = ...','x dx','dx','e^x dx','1/x dx','B' FROM quizzes q WHERE q.title='Quiz Integral Parsial' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika u=x%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika dv=e^x dx, maka v = ...','x','e^x','ln x','1/e^x','B' FROM quizzes q WHERE q.title='Quiz Integral Parsial' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika dv%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Hasil ∫x e^x dx adalah ...','e^x(x−1)+C','xe^x+C','e^x(x+1)+C','x²e^x+C','A' FROM quizzes q WHERE q.title='Quiz Integral Parsial' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Hasil%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika f(x)≥0 pada [a,b], luas di bawah kurva adalah ...','∫f(x)dx','∫ₐᵇf(x)dx','f(b)−f(a)','f(a)+f(b)','B' FROM quizzes q WHERE q.title='Quiz Luas Daerah' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Untuk dua kurva, luas biasanya menggunakan ...','kurva bawah−atas','kurva atas−bawah','jumlah kurva','hasil kali kurva','B' FROM quizzes q WHERE q.title='Quiz Luas Daerah' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Untuk dua%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Langkah pertama sebelum mencari luas dua kurva adalah ...','Menghapus batas','Menentukan titik potong','Mengalikan fungsi','Menurunkan semua fungsi','B' FROM quizzes q WHERE q.title='Quiz Luas Daerah' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Langkah pertama%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫₀¹ x dx = ...','1/4','1/2','1','2','B' FROM quizzes q WHERE q.title='Quiz Luas Daerah' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '∫₀¹ x%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Sketsa grafik membantu menentukan ...','Password','Kurva atas dan bawah','Konstanta C','Nama fungsi','B' FROM quizzes q WHERE q.title='Quiz Luas Daerah' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Sketsa%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Volume metode cakram terhadap sumbu x adalah ...','π∫f(x)dx','π∫[f(x)]²dx','∫πf(x)dx','2π∫f(x)dx','B' FROM quizzes q WHERE q.title='Quiz Volume Benda Putar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika y=x diputar pada 0≤x≤2 terhadap sumbu x, jari-jari cakram adalah ...','x','2','x²','π','A' FROM quizzes q WHERE q.title='Quiz Volume Benda Putar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika y=x%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Faktor π muncul karena ...','Keliling persegi','Luas lingkaran','Turunan x','Batas integral','B' FROM quizzes q WHERE q.title='Quiz Volume Benda Putar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Faktor%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'∫₀²x²dx = ...','2','8/3','4','8','B' FROM quizzes q WHERE q.title='Quiz Volume Benda Putar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '∫₀²x²%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Volume y=x pada 0≤x≤2 adalah ...','2π','8π/3','4π','8π','B' FROM quizzes q WHERE q.title='Quiz Volume Benda Putar' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Volume y=x%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Mean data 2,4,4,5,7 adalah ...','4','4,2','4,4','5','C' FROM quizzes q WHERE q.title='Quiz Statistika' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Median data 2,4,4,5,7 adalah ...','2','4','5','7','B' FROM quizzes q WHERE q.title='Quiz Statistika' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Median%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Modus adalah ...','Nilai tengah','Nilai terbesar','Nilai yang paling sering muncul','Selisih maksimum-minimum','C' FROM quizzes q WHERE q.title='Quiz Statistika' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Modus%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Range data 2,4,4,5,7 adalah ...','3','4','5','7','C' FROM quizzes q WHERE q.title='Quiz Statistika' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Range%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Langkah penting sebelum menentukan median adalah ...','Mengurutkan data','Menghapus data','Mengalikan semua data','Membulatkan semua data','A' FROM quizzes q WHERE q.title='Quiz Statistika' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Langkah penting%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika tahap pertama 3 pilihan dan tahap kedua 4 pilihan, total cara adalah ...','7','12','16','24','B' FROM quizzes q WHERE q.title='Quiz Peluang' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika urutan penting, konsep yang sering digunakan adalah ...','Kombinasi','Permutasi','Mean','Median','B' FROM quizzes q WHERE q.title='Quiz Peluang' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika urutan%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Jika urutan tidak penting, konsep yang sering digunakan adalah ...','Permutasi','Kombinasi','Integral','Determinan','B' FROM quizzes q WHERE q.title='Quiz Peluang' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Jika urutan tidak%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Peluang A dengan hasil sama mungkin adalah ...','n(S)/n(A)','n(A)/n(S)','n(A)+n(S)','n(A)−n(S)','B' FROM quizzes q WHERE q.title='Quiz Peluang' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Peluang A%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'5! bernilai ...','20','60','100','120','D' FROM quizzes q WHERE q.title='Quiz Peluang' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE '5!%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Translasi (2,−1) dengan vektor (3,4) menghasilkan ...','(5,3)','(−1,3)','(5,−5)','(2,4)','A' FROM quizzes q WHERE q.title='Quiz Transformasi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Refleksi digunakan untuk ...','Memindahkan titik dengan vektor','Mencerminkan objek','Mengubah ukuran saja','Menentukan mean','B' FROM quizzes q WHERE q.title='Quiz Transformasi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Refleksi%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Rotasi berarti ...','Memutar objek','Membagi objek','Menjumlahkan titik','Menghapus titik','A' FROM quizzes q WHERE q.title='Quiz Transformasi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Rotasi%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Dilatasi mengubah ...','Ukuran berdasarkan faktor skala','Nama titik','Nilai mean','Batas integral','A' FROM quizzes q WHERE q.title='Quiz Transformasi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Dilatasi%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Translasi memakai konsep ...','Vektor','Determinan','Median','Integral','A' FROM quizzes q WHERE q.title='Quiz Transformasi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Translasi memakai%');

INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Determinan [[2,1],[3,4]] adalah ...','3','5','6','8','B' FROM quizzes q WHERE q.title='Quiz Matriks' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Matriks dapat dijumlahkan jika ...','Ordonya sama','Semua elemennya sama','Determinannya sama','Jumlah kolom berbeda','A' FROM quizzes q WHERE q.title='Quiz Matriks' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Matriks dapat%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Perkalian AB dapat dilakukan jika ...','Kolom A = baris B','Baris A = kolom B selalu','A dan B harus sama','Determinannya 1','A' FROM quizzes q WHERE q.title='Quiz Matriks' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Perkalian AB%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Untuk [[a,b],[c,d]], determinan adalah ...','ab−cd','ad−bc','ac−bd','a+b+c+d','B' FROM quizzes q WHERE q.title='Quiz Matriks' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Untuk [[a,b]%');
INSERT INTO questions(quiz_id,question,option_a,option_b,option_c,option_d,correct_option)
SELECT q.id,'Dalam perkalian matriks digunakan pola ...','Baris × kolom','Baris + baris','Kolom + kolom','Diagonal saja','A' FROM quizzes q WHERE q.title='Quiz Matriks' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id AND question LIKE 'Dalam perkalian%');
