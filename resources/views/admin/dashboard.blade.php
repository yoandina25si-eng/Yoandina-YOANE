@extends('layouts.admin.app')

@section('title', 'Dashboard')

@section('content')
<div class="py-4">
    <h1 class="h4 mb-1">Selamat datang, {{ Auth::user()->name }}</h1>
    <p class="mb-0 text-gray-600">Ringkasan toko Yoane Fashion Brand hari ini.</p>
</div>

<div class="row">
    @php
        $stats = [
            ['Produk', number_format($productCount, 0, ',', '.'), 'text-primary'],
            ['Total stok', number_format($totalStock, 0, ',', '.').' pcs', 'text-success'],
            ['Nilai persediaan', 'Rp '.number_format($stockValue, 0, ',', '.'), 'text-gray-900'],
            ['Pelanggan', number_format($pelangganCount, 0, ',', '.'), 'text-info'],
        ];
    @endphp
    @foreach ($stats as [$label, $value, $color])
        <div class="col-12 col-sm-6 col-xl-3 mb-4">
            <div class="card border-0 shadow">
                <div class="card-body">
                    <div class="small text-gray-500 text-uppercase fw-bold">{{ $label }}</div>
                    <div class="h4 mb-0 mt-2 {{ $color }}">{{ $value }}</div>
                </div>
            </div>
        </div>
    @endforeach
</div>

<div class="row">
    <div class="col-12 col-xl-6 mb-4">
        <div class="card border-0 shadow h-100">
            <div class="card-header border-bottom d-flex justify-content-between align-items-center">
                <h2 class="fs-6 fw-bold mb-0">Produk per kategori</h2>
                <a href="{{ route('admin.categories.index') }}" class="btn btn-sm btn-outline-gray-600">Kelola</a>
            </div>
            <div class="table-responsive">
                <table class="table table-centered table-nowrap mb-0 rounded">
                    <thead class="thead-light"><tr><th>Kategori</th><th class="text-end">Jumlah produk</th></tr></thead>
                    <tbody>
                        @forelse ($categories as $c)
                            <tr><td>{{ $c->name }}</td><td class="text-end">{{ $c->products_count }}</td></tr>
                        @empty
                            <tr><td colspan="2" class="text-center text-gray-500">Belum ada kategori.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="col-12 col-xl-6 mb-4">
        <div class="card border-0 shadow h-100">
            <div class="card-header border-bottom"><h2 class="fs-6 fw-bold mb-0">Stok menipis (≤ 5)</h2></div>
            <div class="table-responsive">
                <table class="table table-centered table-nowrap mb-0 rounded">
                    <thead class="thead-light"><tr><th>Produk</th><th class="text-end">Sisa stok</th></tr></thead>
                    <tbody>
                        @forelse ($lowStock as $p)
                            <tr><td>{{ $p->name }}</td><td class="text-end"><span class="badge bg-{{ $p->stock == 0 ? 'danger' : 'warning' }}">{{ $p->stock }}</span></td></tr>
                        @empty
                            <tr><td colspan="2" class="text-center text-gray-500">Semua stok aman.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="col-12 mb-4">
        <div class="card border-0 shadow">
            <div class="card-header border-bottom d-flex justify-content-between align-items-center">
                <h2 class="fs-6 fw-bold mb-0">Pelanggan terbaru</h2>
                <a href="{{ route('admin.pelanggan.index') }}" class="btn btn-sm btn-outline-gray-600">Lihat semua</a>
            </div>
            <div class="table-responsive">
                <table class="table table-centered table-nowrap mb-0 rounded">
                    <thead class="thead-light"><tr><th>Nama</th><th>Email</th><th>Telepon</th></tr></thead>
                    <tbody>
                        @forelse ($latestPelanggan as $p)
                            <tr><td>{{ $p->full_name }}</td><td>{{ $p->email }}</td><td>{{ $p->phone }}</td></tr>
                        @empty
                            <tr><td colspan="3" class="text-center text-gray-500">Belum ada pelanggan.</td></tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
