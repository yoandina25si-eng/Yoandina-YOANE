@extends('layouts.admin.app')

@section('title', 'Edit Produk')

@section('content')
<div class="py-4">
    <nav aria-label="breadcrumb" class="d-none d-md-inline-block">
        <ol class="breadcrumb breadcrumb-dark breadcrumb-transparent">
            <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="{{ route('admin.products.index') }}">Produk</a></li>
            <li class="breadcrumb-item active">Edit Data</li>
        </ol>
    </nav>
    <h1 class="h4">Edit Produk</h1>
</div>
<div class="card border-0 shadow mb-4"><div class="card-body">
    <form action="{{ route('admin.products.update', $product) }}" method="POST" enctype="multipart/form-data">
        @csrf
        @method('PUT')
        @include('admin.products.form')
        <div class="mt-3">
            <button type="submit" class="btn btn-info">Simpan Perubahan</button>
            <a href="{{ route('admin.products.index') }}" class="btn btn-outline-gray-600">Batal</a>
        </div>
    </form>
</div></div>
@endsection
