<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

/**
 * Kategori dan produk fashion wanita dengan nama, harga (Rupiah) dan stok yang realistis.
 * Aman dijalankan berulang (updateOrCreate).
 */
class CreateCatalogDummy extends Seeder
{
    public function run(): void
    {
        $katalog = [
            'Dress' => [
                ['Maxi Dress Plisket Olivia', 289000, 24],
                ['Maxi Dress Linen Amara', 319000, 18],
                ['Mini Dress Polkadot Sera', 199000, 31],
                ['Wrap Dress Floral Kinanti', 249000, 22],
                ['Setelan Tenun Lurik Modern Ayu', 359000, 12],
            ],
            'Blouse' => [
                ['Blouse Katun Puff Sleeve Naya', 149000, 40],
                ['Kemeja Oversize Poplin Dira', 179000, 35],
                ['Blouse Ruffle Chiffon Laras', 169000, 27],
                ['Kemeja Linen Crop Rani', 159000, 29],
                ['Blouse Batik Kontemporer Sekar', 199000, 16],
            ],
            'Rok' => [
                ['Rok Plisket Panjang Alya', 169000, 38],
                ['Rok Midi A-Line Denim Tiara', 189000, 21],
                ['Rok Satin Bias Cut Zahra', 209000, 14],
                ['Rok Lilit Linen Mentari', 159000, 26],
            ],
            'Celana' => [
                ['Kulot Cullotes Crinkle Salsa', 149000, 45],
                ['Celana Kain Highwaist Reina', 229000, 19],
                ['Jeans Wide Leg Vintage Gita', 269000, 23],
                ['Celana Linen Palazzo Nadine', 189000, 30],
            ],
            'Outerwear' => [
                ['Blazer Oversize Crepe Anindya', 349000, 11],
                ['Cardigan Rajut Longgar Embun', 219000, 25],
                ['Outer Tenun Kimono Sakura', 259000, 9],
                ['Jaket Denim Crop Fiona', 329000, 7],
            ],
            'Hijab' => [
                ['Pashmina Ceruty Babydoll Premium', 69000, 120],
                ['Hijab Segi Empat Voal Ultrafine', 59000, 150],
                ['Bergo Instan Jersey Kayla', 55000, 90],
                ['Pashmina Plisket Shimmer Nuri', 79000, 64],
            ],
            'Aksesoris' => [
                ['Tote Bag Kanvas Yoane Signature', 129000, 52],
                ['Anting Mutiara Sintetis Pearl Drop', 49000, 80],
                ['Ikat Pinggang Kulit Sintetis Mini', 69000, 40],
                ['Scarf Sutra Motif Kupu-kupu', 99000, 33],
            ],
        ];

        foreach ($katalog as $namaKategori => $produk) {
            $kategori = Category::updateOrCreate(
                ['slug' => Str::slug($namaKategori)],
                ['name' => $namaKategori]
            );

            foreach ($produk as [$nama, $harga, $stok]) {
                Product::updateOrCreate(
                    ['name' => $nama],
                    [
                        'category_id' => $kategori->id,
                        'category_name' => $kategori->name,
                        'price' => $harga,
                        'stock' => $stok,
                    ]
                );
            }
        }
    }
}
