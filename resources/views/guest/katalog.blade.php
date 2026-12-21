@extends('layouts.app', ['title' => 'Katalog | Yoane'])

@section('content')
<div class="container py-5">
    <p class="small text-uppercase muted mb-1">Katalog</p>
    <h1 class="font-custom mb-4">Temukan gaya favoritmu</h1>

    <form method="GET" action="{{ route('katalog') }}" class="row g-2 mb-4">
        <div class="col-md-4">
            <input type="text" name="search" value="{{ request('search') }}" class="form-control" placeholder="Cari produk…">
        </div>
        <div class="col-md-3">
            <select name="category" class="form-select" onchange="this.form.submit()">
                <option value="">Semua kategori</option>
                @foreach ($categories as $c)
                    <option value="{{ $c->id }}" @selected(request('category') == $c->id)>{{ $c->name }}</option>
                @endforeach
            </select>
        </div>
        <div class="col-auto"><button class="btn btn-rose">Cari</button></div>
        @if (request()->hasAny(['search', 'category']))
            <div class="col-auto"><a href="{{ route('katalog') }}" class="btn btn-outline-secondary">Reset</a></div>
        @endif
    </form>

    <div class="row g-4">
        @forelse ($products as $product)
            <div class="col-6 col-md-4 col-lg-3">@include('guest.partials.product-card', ['product' => $product])</div>
        @empty
            <div class="col-12"><p class="muted">Produk tidak ditemukan.</p></div>
        @endforelse
    </div>

    <div class="mt-4">{{ $products->links('pagination::bootstrap-5') }}</div>
</div>
@endsection
