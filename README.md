# HSMLearn FULL STANDALONE

Web edukasi **SMA Kelas XII – Matematika** siap pakai dengan:

- PHP 8.1+ / 8.3+
- MariaDB / MySQL
- tanpa Laravel
- tanpa CodeIgniter
- tanpa Composer
- tanpa Node/npm
- login + register + logout
- dashboard dengan progress nyata
- 10 materi Matematika
- 10 quiz × 5 soal
- hasil quiz tersimpan
- riwayat quiz
- progress materi tersimpan per user
- UI dark/red modern + animasi + responsive

## Materi yang sudah tersedia

1. Integral Dasar
2. Integral Tentu
3. Integral Substitusi
4. Integral Parsial
5. Luas Daerah dengan Integral
6. Volume Benda Putar
7. Statistika dan Ukuran Penyebaran
8. Peluang dan Kaidah Pencacahan
9. Transformasi Geometri
10. Matriks dan Operasi Dasar

## A. Jalankan di laptop / local

1. Pastikan PHP dan MariaDB aktif.
2. Masuk folder project.
3. Buat database + user:

```bash
sudo mysql < database/setup.sql
```

4. Seed akun demo dan pastikan tabel siap:

```bash
php setup.php
```

5. Jalankan:

```bash
php -S localhost:8083 -t public
```

6. Buka:

`http://localhost:8083`

Demo:
- Email: `demo@hsmlearn.test`
- Password: `password123`

## B. Hosting gratis PHP + MySQL/MariaDB

Untuk hosting seperti InfinityFree:

1. Buat database dari panel hosting.
2. Buka phpMyAdmin.
3. Import `database/hosting-import.sql`.
4. Salin `src/config.php.example` menjadi `src/config.php`.
5. Isi `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASS` dengan data database hosting.
6. Upload isi folder `public/` ke document root / `htdocs/`.
7. Upload folder `src/` di lokasi yang sama dengan `index.php` sehingga struktur sederhananya:

```text
htdocs/
├── index.php
├── .htaccess
├── css/
├── js/
└── src/
    ├── bootstrap.php
    ├── config.php
    └── .htaccess
```

`src/.htaccess` mencegah file konfigurasi dibaca langsung dari browser.

8. Buka domain/subdomain hosting.

> Jangan upload `database/setup.sql` ke folder publik bila tidak diperlukan. Untuk hosting gunakan `database/hosting-import.sql` melalui phpMyAdmin lalu simpan file database di luar document root atau hapus setelah import.

## C. Jika database hosting punya nama/user yang berbeda

Jangan ubah query aplikasi. Cukup ubah 4 nilai di `src/config.php`:

```php
const DB_HOST = '...';
const DB_NAME = '...';
const DB_USER = '...';
const DB_PASS = '...';
```

## Struktur

```text
public/          document root + UI
src/             bootstrap + konfigurasi database
database/        SQL schema + seed materi/quiz
setup.php        setup akun demo untuk local
```

## Catatan keamanan

- Ganti password demo setelah deployment.
- Jangan membagikan `src/config.php`.
- Jangan memasukkan password database ke GitHub.
- Gunakan HTTPS/SSL pada hosting.


## Materi versi polished
Versi ini memperbarui 10 materi Matematika Kelas XII dengan struktur:
konsep inti → rumus → contoh → langkah → tips → latihan mandiri.
Tampilan materi juga memakai kartu rumus, langkah, dan latihan agar lebih mudah dipelajari.

Jika database lama sudah terisi, reset database lalu import `database/setup.sql` untuk mendapatkan seed materi terbaru.


## Final polish
Added a profile page with learning statistics and automatic achievements:
First Lesson, Quiz Starter, Perfect Score, Math Explorer, Quiz Master, and Consistent Learner.
