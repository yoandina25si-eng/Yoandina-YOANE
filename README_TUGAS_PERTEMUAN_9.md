# Implementasi Tugas Pertemuan 9 - Yoane

Project ini menerapkan **Eloquent ORM** dan **Query Builder** pada studi kasus toko pakaian wanita Yoane.

## Fitur yang ditambahkan

- Ringkasan jumlah jenis produk, total stok, dan nilai persediaan.
- Pencarian produk berdasarkan nama atau kategori.
- Filter produk berdasarkan kategori.
- Pagination daftar produk.
- Tambah, edit, dan hapus produk.
- Validasi input dan notifikasi berhasil/gagal.

## Bagian kode yang menerapkan materi

### 1. Eloquent ORM
File: `app/Http/Controllers/ProductController.php`

- `Product::create($validated)` untuk menambahkan produk.
- `$product->update($validated)` untuk memperbarui produk.
- `$product->delete()` untuk menghapus produk.
- `Product $product` menggunakan route model binding Eloquent.
- Model: `app/Models/Product.php`.

### 2. Query Builder
File: `app/Http/Controllers/ProductController.php`, method `index()`

- `DB::table('products')` mengambil data produk.
- `when()` menerapkan pencarian dan filter kategori secara kondisional.
- `selectRaw()` menghitung jumlah produk, total stok, dan nilai persediaan.
- `distinct()` dan `pluck()` mengambil daftar kategori tanpa duplikasi.
- `paginate()` membatasi jumlah data per halaman.

## Cara menjalankan

1. Ekstrak folder project, lalu buka folder `Yoandina-YOANE` di VS Code.
2. Pastikan Laragon menjalankan PHP dan web server.
3. Pastikan ekstensi PHP `pdo_sqlite` dan `sqlite3` aktif jika menggunakan konfigurasi SQLite bawaan.
4. Buka Terminal pada folder project.
5. Jika file `.env` belum ada, salin `.env.example` menjadi `.env`, lalu jalankan:

   ```bash
   php artisan key:generate
   ```

6. Jalankan migrasi jika tabel `products` belum tersedia:

   ```bash
   php artisan migrate
   ```

   Jangan jalankan `migrate:fresh` pada database yang berisi data penting karena perintah tersebut menghapus tabel terlebih dahulu.

7. Jalankan aplikasi:

   ```bash
   php artisan serve
   ```

8. Buka `http://127.0.0.1:8000`.

## Alamat halaman

- `/` : halaman utama Yoane.
- `/products` : dashboard dan daftar produk.
- `/products/create` : tambah produk.
- `/products/{id}/edit` : edit produk.

## Catatan pengujian

Kode PHP dan route telah diperiksa dengan `php -l` dan `php artisan route:list`. Template Blade juga berhasil dikompilasi. Pengujian akses database secara langsung belum dapat dilakukan di lingkungan pemeriksaan ini karena ekstensi PHP SQLite tidak tersedia; jalankan aplikasi melalui PHP Laragon dengan ekstensi SQLite aktif untuk menguji data.
