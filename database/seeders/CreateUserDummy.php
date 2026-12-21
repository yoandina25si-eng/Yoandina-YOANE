<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * Akun pelanggan terdaftar (role pelanggan) dan staf admin tambahan dengan nama Indonesia yang realistis.
 * Password acak (tidak untuk login), akun uji tersedia di CreateFirstUser.
 */
class CreateUserDummy extends Seeder
{
    public function run(): void
    {
        $akun = [
            ['Putri Maharani', 'putri.maharani@gmail.com', 'admin'],
            ['Rizky Pratama', 'rizky.pratama@gmail.com', 'admin'],
            ['Anisa Rahmawati', 'anisa.rahmawati@gmail.com', 'pelanggan'],
            ['Dewi Kusumawardani', 'dewi.kusuma@gmail.com', 'pelanggan'],
            ['Siti Nurhaliza', 'siti.nurhaliza@yahoo.co.id', 'pelanggan'],
            ['Kadek Ayu Lestari', 'kadek.ayu@gmail.com', 'pelanggan'],
            ['Nabila Azzahra', 'nabila.azzahra@gmail.com', 'pelanggan'],
            ['Fitri Handayani', 'fitri.handayani@outlook.com', 'pelanggan'],
            ['Indah Permatasari', 'indah.permata@gmail.com', 'pelanggan'],
            ['Citra Ayu Wulandari', 'citra.wulandari@gmail.com', 'pelanggan'],
            ['Meilani Tanjung', 'meilani.tanjung@gmail.com', 'pelanggan'],
            ['Yunita Sari', 'yunita.sari@yahoo.co.id', 'pelanggan'],
            ['Ratna Dwi Astuti', 'ratna.astuti@gmail.com', 'pelanggan'],
            ['Bunga Citra Lestari', 'bunga.citra@gmail.com', 'pelanggan'],
            ['Agustina Simanjuntak', 'agustina.sim@gmail.com', 'pelanggan'],
        ];

        foreach ($akun as $i => [$nama, $email, $role]) {
            $user = User::firstOrNew(['email' => $email]);
            if (! $user->exists) {
                $user->password = Hash::make(Str::random(24));
                $user->created_at = now()->subDays(count($akun) * 9 - $i * 9);
            }
            $user->name = $nama;
            $user->role = $role;
            $user->save();
        }
    }
}
