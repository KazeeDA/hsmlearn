SET NAMES utf8mb4;
SET collation_connection = 'utf8mb4_unicode_ci';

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
(1,'Integral Dasar','integral-dasar','Mengenal integral sebagai kebalikan turunan dan aturan dasarnya.',
'RINGKASAN KONSEP\n\nIntegral tak tentu adalah antiturunan. Jika F''(x)=f(x), maka ∫f(x)dx = F(x)+C.\n\nATURAN PENTING\n• ∫x^n dx = x^(n+1)/(n+1)+C, untuk n ≠ −1.\n• ∫k dx = kx+C.\n• Integral dari penjumlahan dapat dikerjakan per suku.\n\nCONTOH\n∫(3x²−4x+2)dx = x³−2x²+2x+C.\n\nTIPS\nNaikkan pangkat x satu tingkat, lalu bagi dengan pangkat baru. Jangan lupa +C untuk integral tak tentu.\n\nLATIHAN\n1) ∫5x⁴ dx\n2) ∫(6x−3)dx\n3) Jika F''(x)=2x, tentukan F(x).'),
(1,'Integral Tentu','integral-tentu','Menghitung nilai integral pada interval tertentu.',
'KONSEP\n\nIntegral tentu memiliki batas bawah a dan batas atas b: ∫ₐᵇ f(x)dx = F(b)−F(a), dengan F''(x)=f(x).\n\nCONTOH\nHitung ∫₀² x² dx. Antiturunannya adalah x³/3. Jadi [x³/3]₀² = 8/3.\n\nSIFAT\n• Jika batas sama, hasilnya 0.\n• Membalik batas mengubah tanda.\n• Interval dapat dipecah menjadi beberapa bagian.\n\nTIPS\nCari antiturunan dulu, substitusi batas atas, lalu kurangi dengan hasil batas bawah.'),
(1,'Integral Substitusi','integral-substitusi','Mengubah bentuk integral yang rumit menjadi bentuk sederhana.',
'IDE UTAMA\n\nGunakan substitusi ketika ada fungsi g(x) dan turunannya g''(x) di dalam integran. Misalkan u=g(x), maka du=g''(x)dx.\n\nCONTOH\n∫2x(x²+1)³ dx. Ambil u=x²+1 sehingga du=2x dx. Integral berubah menjadi ∫u³du = u⁴/4+C = (x²+1)⁴/4+C.\n\nLANGKAH\n1. Tentukan u.\n2. Cari du.\n3. Ubah seluruh integral ke u.\n4. Integralkan.\n5. Kembalikan u ke x.'),
(1,'Integral Parsial','integral-parsial','Menyelesaikan integral hasil kali dua fungsi.',
'RUMUS\n\n∫u dv = uv − ∫v du.\n\nPILIH u\nBiasanya pilih fungsi yang lebih mudah diturunkan sebagai u, sedangkan bagian yang mudah diintegralkan dipilih sebagai dv.\n\nCONTOH\n∫x e^x dx. Ambil u=x dan dv=e^x dx. Maka du=dx dan v=e^x. Hasilnya xe^x−∫e^x dx = e^x(x−1)+C.\n\nTIPS\nSetelah memilih u dan dv, tulis du dan v dengan rapi agar tanda dan perhitungan tidak tertukar.'),
(1,'Luas Daerah dengan Integral','luas-daerah-integral','Menggunakan integral untuk mencari luas daerah di bawah atau di antara kurva.',
'KONSEP\n\nJika f(x) ≥ 0 pada [a,b], luas di bawah kurva adalah A=∫ₐᵇ f(x)dx. Jika ada dua kurva, luasnya biasanya ∫ₐᵇ (f(x)−g(x))dx dengan f sebagai kurva atas.\n\nLANGKAH\n1. Tentukan titik potong jika diperlukan.\n2. Tentukan kurva atas dan bawah.\n3. Buat integral selisih.\n4. Hitung menggunakan antiturunan.\n\nTIPS\nSketsa sederhana sering membantu menghindari kesalahan menentukan fungsi atas dan bawah.'),
(1,'Volume Benda Putar','volume-benda-putar','Menghitung volume hasil rotasi daerah terhadap sumbu.',
'RUMUS DISK METHOD\n\nJika daerah diputar terhadap sumbu x dan jari-jari berupa f(x), volume V=π∫ₐᵇ[f(x)]²dx.\n\nCONTOH\nDaerah di bawah y=x pada 0≤x≤2 diputar terhadap sumbu x. V=π∫₀²x²dx=8π/3.\n\nTIPS\nTentukan dulu sumbu putar, jari-jari, dan interval. Jangan lupa faktor π pada metode cakram.'),
(1,'Statistika dan Ukuran Penyebaran','statistika','Memahami mean, median, modus, kuartil, dan ukuran penyebaran data.',
'RINGKASAN\n\nMean adalah jumlah seluruh data dibagi banyak data. Median adalah nilai tengah setelah data diurutkan. Modus adalah data yang paling sering muncul.\n\nJANGKAUAN\nRange = nilai maksimum − nilai minimum.\n\nCONTOH\nData 2,4,4,5,7 memiliki mean 22/5=4,4, median 4, modus 4, dan range 5.\n\nTIPS\nUntuk median, selalu urutkan data terlebih dahulu. Untuk data berjumlah genap, median adalah rata-rata dua nilai tengah.'),
(1,'Peluang dan Kaidah Pencacahan','peluang','Menghitung banyak kemungkinan dan peluang suatu kejadian.',
'KAIDAH PERKALIAN\n\nJika tahap pertama memiliki m pilihan dan tahap kedua memiliki n pilihan, total cara m×n.\n\nPERMUTASI\nSusunan r objek dari n objek: P(n,r)=n!/(n−r)!.\n\nKOMBINASI\nPemilihan r objek dari n objek tanpa memperhatikan urutan: C(n,r)=n!/[r!(n−r)!].\n\nPELUANG\nUntuk ruang sampel berhingga dengan hasil sama mungkin, P(A)=n(A)/n(S).\n\nTIPS\nJika urutan penting, pertimbangkan permutasi. Jika urutan tidak penting, biasanya kombinasi.'),
(1,'Transformasi Geometri','transformasi-geometri','Translasi, refleksi, rotasi, dan dilatasi pada koordinat.',
'JENIS TRANSFORMASI\n\nTranslasi memindahkan titik dengan vektor tertentu. Refleksi mencerminkan titik terhadap garis. Rotasi memutar titik terhadap pusat dengan sudut tertentu. Dilatasi mengubah ukuran berdasarkan faktor skala.\n\nCONTOH\nTranslasi titik (2,−1) dengan vektor (3,4) menghasilkan (5,3).\n\nTIPS\nTuliskan aturan transformasi sebelum menghitung koordinat agar tanda negatif tidak tertukar.'),
(1,'Matriks dan Operasi Dasar','matriks','Memahami bentuk matriks, penjumlahan, perkalian, dan determinan sederhana.',
'KONSEP\n\nMatriks adalah susunan bilangan dalam baris dan kolom. Dua matriks dapat dijumlahkan jika ordonya sama. Perkalian AB dapat dilakukan jika banyak kolom A sama dengan banyak baris B.\n\nDETERMINAN 2×2\nUntuk A=[[a,b],[c,d]], det(A)=ad−bc.\n\nCONTOH\nJika A=[[2,1],[3,4]], det(A)=2·4−1·3=5.\n\nTIPS\nPada perkalian matriks, gunakan konsep baris dikali kolom, bukan elemen yang bersesuaian.' )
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
SELECT q.id,'Untuk ∫2x(x²+1)³ dx, substitusi yang tepat adalah ...','u=2x','u=x²+1','u=x³','u=(x²+1)³','B' FROM quizzes q WHERE q.title='Quiz Integral Substitusi' AND NOT EXISTS(SELECT 1 FROM questions WHERE quiz_id=q.id);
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
