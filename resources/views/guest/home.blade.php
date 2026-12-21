@extends('layouts.app')

@section('content')
<div class="container py-5">
    <section class="hero mb-5">
        <div class="row align-items-center">
            <div class="col-lg-7">
                <p class="text-uppercase small fw-semibold muted mb-3" style="letter-spacing:.2em">Koleksi baru · Gaya baru</p>
                <h1 class="display-4 fw-semibold font-custom">Temukan momen<br><span style="color:var(--rose)">fashion harianmu.</span></h1>
                <p class="muted fs-5 mt-3">Pakaian wanita yang trendi dan nyaman untuk menemani setiap aktivitasmu.</p>
                <a href="{{ route('katalog') }}" class="btn btn-rose btn-lg mt-2">Lihat Katalog</a>
            </div>
            <div class="col-lg-5 text-center d-none d-lg-block">
                <img src="{{ asset('assets/images/logo.png') }}" alt="Yoane Fashion Brand" class="img-fluid" style="max-height:170px">
            </div>
        </div>
    </section>

    <div class="d-flex justify-content-between align-items-end mb-4">
        <div>
            <p class="small text-uppercase muted mb-1">Pilihan untukmu</p>
            <h2 class="font-custom">Produk terbaru</h2>
        </div>
        <a href="{{ route('katalog') }}" class="text-decoration-none" style="color:var(--rose)">Lihat semua →</a>
    </div>

    <div class="row g-4">
        @forelse ($products as $product)
            <div class="col-6 col-md-4 col-lg-3">
                @include('guest.partials.product-card', ['product' => $product])
            </div>
        @empty
            <div class="col-12">
                <div class="p-5 text-center rounded-4" style="background:#fff;border:1px dashed var(--line)">
                    <h5>Produk segera hadir</h5>
                    <p class="muted mb-0">Koleksi Yoane sedang disiapkan.</p>
                </div>
            </div>
        @endforelse
    </div>
</div>
@endsection
