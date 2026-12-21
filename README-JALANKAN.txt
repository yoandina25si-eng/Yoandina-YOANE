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

DATABASE`n- Project memakai MySQL (database: yoane, user root tanpa password, port 3306).`n- Dump lengkap: database/yoane.sql (import lewat phpMyAdmin) atau jalankan php artisan migrate --seed (butuh PHP 8.4+).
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


FITUR PERTEMUAN 5 - 12 (RINGKAS)
- P5  : redirect + flash data (/pertanyaan), folder public/assets/{css,fonts,images,js}, template admin Volt (public/assets-admin).
- P6  : CRUD Pelanggan (migration, model, resource controller, validasi) di /admin/pelanggan.
- P7  : Partial view admin (resources/views/layouts/admin/*), menu aktif, CRUD User di /admin/user.
- P10 : Seeder (CreateFirstUser, CreateUserDummy, CreateCatalogDummy, CreatePelangganDummy), pagination, filter gender, search + Clear.
- P11 : Login/logout, session last_login, middleware checkislogin + checkrole, role admin/pelanggan.
- P12 : Login Google (Socialite) dan Notification email WelcomeUser saat admin menambah user.

AKUN UJI: admin@gmail.com / admin  dan  pelanggan@gmail.com / pelanggan
LOGIN GOOGLE: redirect URL di .env harus sama dengan yang didaftarkan di Google Cloud (http://127.0.0.1:8000/google/callback), jadi jalankan di port 8000.
EMAIL: MAIL_MAILER=log (email ditulis ke storage/logs/laravel.log). Untuk Gmail isi MAIL_MAILER=smtp, MAIL_HOST=smtp.gmail.com, MAIL_PORT=587, MAIL_USERNAME, MAIL_PASSWORD (App Password).
