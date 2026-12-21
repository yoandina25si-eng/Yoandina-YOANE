@extends('layouts.admin.app')

@section('title', 'Pelanggan')

@section('content')
<div class="d-flex justify-content-between w-100 flex-wrap py-4">
    <div class="mb-3 mb-lg-0">
        <h1 class="h4">Data Pelanggan</h1>
        <p class="mb-0">Kelola data pelanggan Yoane ({{ number_format($dataPelanggan->total(), 0, ',', '.') }} data).</p>
    </div>
    <div>
        <a href="{{ route('admin.pelanggan.create') }}" class="btn btn-primary d-inline-flex align-items-center">
            <svg class="icon icon-xs me-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path></svg>
            Tambah Pelanggan
        </a>
    </div>
</div>

<div class="card border-0 shadow mb-4">
    <div class="card-body">
        <form method="GET" action="{{ route('admin.pelanggan.index') }}" class="mb-3">
            <div class="row g-2">
                <div class="col-md-2">
                    <select name="gender" class="form-select" onchange="this.form.submit()">
                        <option value="">Semua gender</option>
                        <option value="Male" {{ request('gender') == 'Male' ? 'selected' : '' }}>Male</option>
                        <option value="Female" {{ request('gender') == 'Female' ? 'selected' : '' }}>Female</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <div class="input-group">
                        <input type="text" name="search" class="form-control" value="{{ request('search') }}" placeholder="Cari nama, email, telepon" aria-label="Cari">
                        <button type="submit" class="input-group-text" aria-label="Cari">
                            <svg class="icon icon-xxs" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M8 4a4 4 0 100 8 4 4 0 000-8zM2 8a6 6 0 1110.89 3.476l4.817 4.817a1 1 0 01-1.414 1.414l-4.816-4.816A6 6 0 012 8z" clip-rule="evenodd"></path></svg>
                        </button>
                        @if (request('search'))
                            <a href="{{ request()->fullUrlWithQuery(['search' => null]) }}" class="btn btn-outline-gray-600" id="clear-search">Hapus</a>
                        @endif
                    </div>
                </div>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table table-centered table-nowrap table-hover mb-0 table-pelanggan" id="table-pelanggan">
                <thead class="thead-light">
                    <tr>
                        <th>No</th>
                        <th>Nama</th>
                        <th>Tgl. Lahir</th>
                        <th>Gender</th>
                        <th>Email</th>
                        <th>Telepon</th>
                        <th class="text-end">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse ($dataPelanggan as $item)
                        <tr>
                            <td>{{ ($dataPelanggan->currentPage() - 1) * $dataPelanggan->perPage() + $loop->iteration }}</td>
                            <td class="fw-bold">{{ $item->full_name }}</td>
                            <td>{{ $item->birthday?->translatedFormat('d M Y') }}</td>
                            <td>{{ $item->gender }}</td>
                            <td>{{ $item->email }}</td>
                            <td>{{ $item->phone }}</td>
                            <td class="text-end">
                                <a href="{{ route('admin.pelanggan.edit', $item->pelanggan_id) }}" class="btn btn-sm btn-info">Edit</a>
                                <form action="{{ route('admin.pelanggan.destroy', $item->pelanggan_id) }}" method="POST" class="d-inline form-hapus" data-nama="{{ $item->full_name }}">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                                </form>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="7" class="text-center text-gray-500 py-4">Data pelanggan tidak ditemukan.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="mt-3">
            {{ $dataPelanggan->onEachSide(1)->links('pagination::bootstrap-5') }}
        </div>
    </div>
</div>
@endsection
