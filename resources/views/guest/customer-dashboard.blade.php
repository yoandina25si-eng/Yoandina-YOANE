@extends('layouts.app', ['title' => 'Akun Saya | Yoane'])

@section('content')
<div class="container py-5">
    <div class="hero">
        <p class="small text-uppercase muted">Area pelanggan</p>
        <h1 class="font-custom">Halo, {{ auth()->user()->name }}!</h1>
        <p class="muted">Kamu masuk sebagai <strong>Pelanggan</strong>. Login terakhir: {{ session('last_login', '-') }}.</p>
        <a href="{{ route('katalog') }}" class="btn btn-rose">Mulai Belanja</a>
    </div>
</div>
@endsection
