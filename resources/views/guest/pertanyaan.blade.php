@extends('layouts.app', ['title' => 'Tanya Kami | Yoane'])

@section('content')
<div class="container">
    <div class="auth-card">
        <p class="small text-uppercase muted">Hubungi kami</p>
        <h2 class="font-custom">Punya pertanyaan?</h2>
        <p class="muted">Tulis pertanyaanmu tentang produk, ukuran, atau pesanan. Kami balas lewat email.</p>

        <form method="POST" action="{{ route('pertanyaan.store') }}">
            @csrf
            <div class="mb-3">
                <label class="form-label">Nama</label>
                <input type="text" name="nama" value="{{ old('nama') }}" class="form-control @error('nama') is-invalid @enderror" required>
                @error('nama')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" value="{{ old('email') }}" class="form-control @error('email') is-invalid @enderror" required>
                @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="mb-3">
                <label class="form-label">Pertanyaan</label>
                <textarea name="pertanyaan" rows="4" class="form-control @error('pertanyaan') is-invalid @enderror" required>{{ old('pertanyaan') }}</textarea>
                @error('pertanyaan')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <button class="btn btn-rose w-100">Kirim Pertanyaan</button>
        </form>
    </div>
</div>
@endsection
