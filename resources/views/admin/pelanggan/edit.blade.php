@extends('layouts.admin.app')

@section('title', 'Edit Pelanggan')

@section('content')
<div class="py-4">
    <nav aria-label="breadcrumb" class="d-none d-md-inline-block">
        <ol class="breadcrumb breadcrumb-dark breadcrumb-transparent">
            <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="{{ route('admin.pelanggan.index') }}">Pelanggan</a></li>
            <li class="breadcrumb-item active" aria-current="page">Edit Data</li>
        </ol>
    </nav>
    <h1 class="h4">Edit Pelanggan</h1>
</div>

<div class="card border-0 shadow mb-4"><div class="card-body">
    <form action="{{ route('admin.pelanggan.update', $dataPelanggan->pelanggan_id) }}" method="POST">
        @csrf
        @method('PUT')
        @include('admin.pelanggan._form')
        <div class="mt-3">
            <button type="submit" class="btn btn-info">Simpan Perubahan</button>
            <a href="{{ route('admin.pelanggan.index') }}" class="btn btn-outline-gray-600">Batal</a>
        </div>
    </form>
</div></div>
@endsection
