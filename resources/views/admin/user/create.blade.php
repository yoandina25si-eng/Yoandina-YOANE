@extends('layouts.admin.app')

@section('title', 'Tambah User')

@section('content')
<div class="py-4">
    <nav aria-label="breadcrumb" class="d-none d-md-inline-block">
        <ol class="breadcrumb breadcrumb-dark breadcrumb-transparent">
            <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="{{ route('admin.user.index') }}">User</a></li>
            <li class="breadcrumb-item active">Tambah Data</li>
        </ol>
    </nav>
    <h1 class="h4">Tambah User</h1>
    <p class="text-gray-600 mb-0">Setelah disimpan, email selamat datang dikirim ke user baru.</p>
</div>
<div class="card border-0 shadow mb-4"><div class="card-body">
    <form action="{{ route('admin.user.store') }}" method="POST">
        @csrf
        @include('admin.user._form')
        <div class="mt-3">
            <button type="submit" class="btn btn-gray-800">Simpan</button>
            <a href="{{ route('admin.user.index') }}" class="btn btn-outline-gray-600">Batal</a>
        </div>
    </form>
</div></div>
@endsection
