@extends('layouts.admin.app')

@section('title', 'Produk')

@section('content')
<div class="d-flex justify-content-between w-100 flex-wrap py-4">
    <div class="mb-3 mb-lg-0">
        <h1 class="h4">Produk Fashion</h1>
        <p class="mb-0">Kelola koleksi produk Yoane ({{ $products->total() }} produk).</p>
    </div>
    <div>
        <a href="{{ route('admin.categories.index') }}" class="btn btn-outline-gray-600 me-2">Kelola Kategori</a>
        <a href="{{ route('admin.products.create') }}" class="btn btn-primary">Tambah Produk</a>
    </div>
</div>

<div class="card border-0 shadow mb-4"><div class="card-body">
    <form method="GET" action="{{ route('admin.products.index') }}" class="mb-3">
        <div class="row g-2">
            <div class="col-md-3">
                <select name="category_id" class="form-select" onchange="this.form.submit()">
                    <option value="">Semua kategori</option>
                    @foreach ($categories as $c)
                        <option value="{{ $c->id }}" @selected(request('category_id') == $c->id)>{{ $c->name }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-4">
                <div class="input-group">
                    <input type="text" name="search" class="form-control" value="{{ request('search') }}" placeholder="Cari nama produk">
                    <button type="submit" class="input-group-text" aria-label="Cari"><svg class="icon icon-xxs" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M8 4a4 4 0 100 8 4 4 0 000-8zM2 8a6 6 0 1110.89 3.476l4.817 4.817a1 1 0 01-1.414 1.414l-4.816-4.816A6 6 0 012 8z" clip-rule="evenodd"></path></svg></button>
                    @if (request('search'))
                        <a href="{{ request()->fullUrlWithQuery(['search' => null]) }}" class="btn btn-outline-gray-600">Hapus</a>
                    @endif
                </div>
            </div>
        </div>
    </form>

    <div class="table-responsive">
        <table class="table table-centered table-nowrap table-hover mb-0">
            <thead class="thead-light"><tr><th>No</th><th>Nama Produk</th><th>Kategori</th><th class="text-end">Harga</th><th class="text-end">Stok</th><th class="text-end">Aksi</th></tr></thead>
            <tbody>
                @forelse ($products as $product)
                    <tr>
                        <td>{{ ($products->currentPage() - 1) * $products->perPage() + $loop->iteration }}</td>
                        <td class="fw-bold">{{ $product->name }}</td>
                        <td>{{ $product->category->name ?? 'Belum dikategorikan' }}</td>
                        <td class="text-end">Rp {{ number_format($product->price, 0, ',', '.') }}</td>
                        <td class="text-end"><span class="badge bg-{{ $product->stock <= 5 ? 'warning' : 'success' }}">{{ $product->stock }}</span></td>
                        <td class="text-end">
                            <a href="{{ route('admin.products.edit', $product) }}" class="btn btn-sm btn-info">Edit</a>
                            <form action="{{ route('admin.products.destroy', $product) }}" method="POST" class="d-inline form-hapus" data-nama="{{ $product->name }}">
                                @csrf @method('DELETE')
                                <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="6" class="text-center text-gray-500 py-4">Belum ada produk.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
    <div class="mt-3">{{ $products->onEachSide(1)->links('pagination::bootstrap-5') }}</div>
</div></div>
@endsection
