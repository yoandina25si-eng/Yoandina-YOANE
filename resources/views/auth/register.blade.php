@extends('layouts.auth.app')

@section('title', 'Daftar')

@section('content')
    <div class="bg-white shadow border-0 rounded border-light p-4 p-lg-5 w-100 fmxw-500">
        <div class="text-center mb-4">
            <a href="{{ route('home') }}"><img src="{{ asset('assets/images/logo.png') }}" alt="Yoane Fashion Brand" class="auth-logo"></a>
            <h1 class="mb-0 h4 mt-2">Buat akun pelanggan</h1>
        </div>

        <form method="POST" action="{{ route('auth.register.store') }}" class="mt-4">
            @csrf
            <div class="mb-3">
                <label for="name">Nama lengkap</label>
                <input type="text" name="name" id="name" value="{{ old('name') }}" class="form-control @error('name') is-invalid @enderror" required autofocus>
                @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="mb-3">
                <label for="email">Email</label>
                <input type="email" name="email" id="email" value="{{ old('email') }}" class="form-control @error('email') is-invalid @enderror" required>
                @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="mb-3">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" class="form-control @error('password') is-invalid @enderror" required>
                @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
            </div>
            <div class="mb-4">
                <label for="password_confirmation">Konfirmasi password</label>
                <input type="password" name="password_confirmation" id="password_confirmation" class="form-control" required>
            </div>
            <div class="d-grid"><button type="submit" class="btn btn-gray-800">Daftar</button></div>
        </form>

        <div class="d-flex justify-content-center align-items-center mt-4">
            <span class="fw-normal">Sudah punya akun? <a href="{{ route('auth.index') }}" class="fw-bold">Masuk</a></span>
        </div>
    </div>
@endsection
