<?php

namespace Database\Seeders;

use App\Models\Pelanggan;
use Faker\Factory;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

/**
 * 100 pelanggan dengan nama, email, telepon (08xx) dan tanggal lahir yang realistis (lokal Indonesia).
 * Faker memakai seed tetap, sehingga datanya sama setiap dijalankan dan aman diulang.
 */
class CreatePelangganDummy extends Seeder
{
    public function run(): void
    {
        $faker = Factory::create('id_ID');
        $faker->seed(2026);

        $prefixTelepon = ['0811', '0812', '0813', '0821', '0822', '0852', '0853', '0857', '0878', '0895', '0896'];
        $domainEmail = ['gmail.com', 'gmail.com', 'gmail.com', 'yahoo.co.id', 'outlook.com', 'icloud.com'];
        $dipakai = [];

        foreach (range(1, 100) as $i) {
            $gender = $faker->randomElement(['Female', 'Female', 'Female', 'Male']);
            $first = $faker->firstName($gender === 'Female' ? 'female' : 'male');
            $last = $faker->lastName();

            $slug = Str::slug($first.'.'.$last, '.');
            $email = $slug.$faker->optional(0.6, '')->numberBetween(1, 99).'@'.$faker->randomElement($domainEmail);
            while (isset($dipakai[$email])) {
                $email = $slug.$faker->numberBetween(100, 999).'@'.$faker->randomElement($domainEmail);
            }
            $dipakai[$email] = true;

            $dibuat = $faker->dateTimeBetween('-18 months', 'now');

            Pelanggan::updateOrCreate(
                ['email' => $email],
                [
                    'first_name' => $first,
                    'last_name' => $last,
                    'birthday' => $faker->dateTimeBetween('1980-01-01', '2007-12-31')->format('Y-m-d'),
                    'gender' => $gender,
                    'phone' => $faker->randomElement($prefixTelepon).$faker->numerify('#######'),
                    'created_at' => $dibuat,
                    'updated_at' => $dibuat,
                ]
            );
        }
    }
}
