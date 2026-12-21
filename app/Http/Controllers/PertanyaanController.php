<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class PertanyaanController extends Controller
{
    public function create()
    {
        return view('guest.pertanyaan');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'nama' => ['required', 'string', 'max:100'],
            'email' => ['required', 'email', 'max:255'],
            'pertanyaan' => ['required', 'string', 'min:10', 'max:1000'],
        ]);

        // Redirect (bukan return view) agar F5 tidak mengirim ulang form, dan pesan tampil lewat flash data
        return redirect()->route('home')
            ->with('info', 'Terima kasih, <strong>'.e($data['nama']).'</strong>! Pertanyaanmu sudah kami terima dan akan dibalas ke '.e($data['email']).'.');
    }
}
