<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class CreateFirstUser extends Seeder
{
    public function run(): void
    {
        // Akun admin pertama
        User::updateOrCreate(
            ['email' => 'admin@yoane.test'],
            [
                'name' => 'Admin Yoane',
                'password' => Hash::make('Admin12345!'),
                'role' => 'admin',
            ]
        );

        // Akun uji per peran: <peran>@gmail.com / nama = <peran> / password = <peran>
        foreach (['admin', 'pelanggan'] as $role) {
            User::updateOrCreate(
                ['email' => $role.'@gmail.com'],
                [
                    'name' => $role,
                    'password' => Hash::make($role),
                    'role' => $role,
                ]
            );
        }
    }
}
