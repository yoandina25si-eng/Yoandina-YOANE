@extends('layouts.auth.app')

@section('title', 'Lupa Password')

@section('content')
    <div class="bg-white shadow border-0 rounded border-light p-4 p-lg-5 w-100 fmxw-500">
        <div class="text-center mb-4">
            <a href="{{ route('home') }}"><img src="{{ asset('assets/images/logo.png') }}" alt="Yoane Fashion Brand" class="auth-logo"></a>
            <h1 class="mb-0 h4 mt-2">Lupa password?</h1>
            <p class="text-gray-600 mt-2 mb-0">Masukkan email akunmu, kami kirim tautan untuk mengatur ulang password.</p>
        </div>

        @if (session('status'))
            <div class="alert alert-success">{{ session('status') }}</div>
        @endif

        <form method="POST" action="{{ route('password.email') }}">
            @csrf
            <div class="mb-4">
                <label for="email">Email</label>
                <input type="email" name="email" id="email" value="{{ old('email') }}" class="form-control @error('email') is-invalid @enderror" required autofocus>
                @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="d-grid"><button type="submit" class="btn btn-gray-800">Kirim tautan reset</button></div>
        </form>

        <div class="text-center mt-4"><a href="{{ route('auth.index') }}">← Kembali ke halaman masuk</a></div>
    </div>
@endsection
