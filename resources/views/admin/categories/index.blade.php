@extends('layouts.admin.app')

@section('title', 'Kategori')

@section('content')
<div class="py-4">
    <h1 class="h4">Kategori Produk</h1>
    <p class="mb-0">Kelompokkan produk fashion berdasarkan kategori.</p>
</div>

<div class="card border-0 shadow mb-4">
    <div class="card-body">
        <form action="{{ route('admin.categories.store') }}" method="POST" class="row g-2">
            @csrf
            <div class="col-md-5"><input name="name" class="form-control" placeholder="Nama kategori baru" value="{{ old('name') }}" required></div>
            <div class="col-auto"><button type="submit" class="btn btn-gray-800">Tambah</button></div>
        </form>
    </div>
</div>

<div class="card border-0 shadow mb-4"><div class="card-body">
    <div class="table-responsive">
        <table class="table table-centered table-nowrap mb-0">
            <thead class="thead-light"><tr><th>Nama Kategori</th><th>Slug</th><th class="text-end">Jumlah Produk</th><th>Ubah Nama</th><th class="text-end">Hapus</th></tr></thead>
            <tbody>
                @forelse ($categories as $category)
                    <tr>
                        <td class="fw-bold">{{ $category->name }}</td>
                        <td>{{ $category->slug }}</td>
                        <td class="text-end">{{ $category->jumlah_produk }}</td>
                        <td>
                            <form action="{{ route('admin.categories.update', $category->id) }}" method="POST" class="d-flex gap-2">
                                @csrf @method('PUT')
                                <input name="name" value="{{ $category->name }}" class="form-control form-control-sm" required>
                                <button type="submit" class="btn btn-sm btn-info">Simpan</button>
                            </form>
                        </td>
                        <td class="text-end">
                            <form action="{{ route('admin.categories.destroy', $category->id) }}" method="POST" class="d-inline form-hapus" data-nama="{{ $category->name }}">
                                @csrf @method('DELETE')
                                <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="5" class="text-center text-gray-500 py-4">Belum ada kategori.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div></div>
@endsection
