YOANE - AUTHENTICATION & AUTHORIZATION
======================================

CARA PALING MUDAH (Laragon)
1. Ekstrak folder Yoandina-YOANE ke C:\laragon\www\
2. Pastikan Laragon sudah terpasang dan PHP 8.3 atau lebih baru tersedia.
3. Buka folder project hasil ekstrak.
4. Klik dua kali JALANKAN-YOANE.bat.
5. Browser akan membuka http://127.0.0.1:8000 setelah migration dan Seeder selesai.

Jika file BAT tidak menemukan PHP:
1. Buka Laragon.
2. Klik Menu > Terminal.
3. Arahkan ke folder project, contoh:
   cd C:\laragon\www\Yoandina-YOANE
4. Jalankan:
   php artisan migrate --seed
   php artisan serve
5. Buka Chrome: http://127.0.0.1:8000

DATABASE
- Project memakai SQLite agar bisa langsung dijalankan tanpa membuat database MySQL.
- File database ada di database/database.sqlite.
- Jangan menjalankan php artisan migrate:fresh karena perintah itu menghapus seluruh tabel dan data.

AKUN ADMIN (dibuat melalui Seeder CreateFirstUser)
Email    : admin@yoane.test
Password : Admin12345!
Role     : Admin

PELANGGAN
- Buka /register untuk membuat akun pelanggan.
- Role pelanggan diberikan otomatis saat registrasi.

FITUR
- /login : Login Admin dan Pelanggan
- /register : Registrasi Pelanggan saja
- /forgot-password : Permintaan link reset password
- /reset-password/{token} : Form password baru
- /admin/dashboard : Dashboard khusus Admin
- /admin/products : CRUD produk khusus Admin
- /pelanggan/dashboard : Halaman khusus Pelanggan

CATATAN LUPA PASSWORD (PENGUJIAN LOKAL)
Mailer disetel ke log agar tidak memerlukan akun SMTP. Setelah mengirim permintaan
lupa password, buka storage/logs/laravel.log, cari teks "Reset Password", lalu
salin URL reset yang tercantum dan buka di browser. Masukkan password baru.

STRUKTUR DATABASE
- Migration tambahan menambahkan kolom role dengan default pelanggan.
- Seeder CreateFirstUser membuat/memperbarui admin@yoane.test sebagai Admin.
- DatabaseSeeder memanggil CreateFirstUser.
