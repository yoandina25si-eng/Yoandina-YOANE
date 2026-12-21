@extends('layouts.auth.app')

@section('title', 'Masuk')

@section('content')
    <div class="bg-white shadow border-0 rounded border-light p-4 p-lg-5 w-100 fmxw-500">
        <div class="text-center mb-4">
            <a href="{{ route('home') }}"><img src="{{ asset('assets/images/logo.png') }}" alt="Yoane Fashion Brand" class="auth-logo"></a>
            <h1 class="mb-0 h4 mt-2">Masuk ke akunmu</h1>
        </div>

        @if (session('status'))
            <div class="alert alert-success">{{ session('status') }}</div>
        @endif
        @if (session('success'))
            <div class="alert alert-success">{{ session('success') }}</div>
        @endif
        @if (session('error'))
            <div class="alert alert-danger">{{ session('error') }}</div>
        @endif
        @if ($errors->any())
            <div class="alert alert-danger">
                <ul class="mb-0 ps-3">
                    @foreach ($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <form method="POST" action="{{ route('auth.login') }}" class="mt-4">
            @csrf
            <div class="form-group mb-4">
                <label for="email">Email</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <svg class="icon icon-xs text-gray-600" fill="currentColor" viewBox="0 0 20 20"><path d="M2.003 5.884L10 9.882l7.997-3.998A2 2 0 0016 4H4a2 2 0 00-1.997 1.884z"></path><path d="M18 8.118l-8 4-8-4V14a2 2 0 002 2h12a2 2 0 002-2V8.118z"></path></svg>
                    </span>
                    <input type="email" name="email" class="form-control" placeholder="nama@email.com" id="email" value="{{ old('email') }}" autocomplete="email" required autofocus>
                </div>
            </div>

            <div class="form-group mb-4">
                <label for="password">Password</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <svg class="icon icon-xs text-gray-600" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"></path></svg>
                    </span>
                    <input type="password" name="password" placeholder="Password" class="form-control" id="password" autocomplete="current-password" required>
                </div>
            </div>

            <div class="d-flex justify-content-between align-items-top mb-4">
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="remember" value="1" id="remember">
                    <label class="form-check-label mb-0" for="remember">Ingat saya</label>
                </div>
                <div><a href="{{ route('password.request') }}" class="small text-right">Lupa password?</a></div>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-gray-800">Masuk</button>
            </div>
        </form>

        <div class="mt-3 mb-3 text-center"><span class="fw-normal">atau masuk dengan</span></div>
        <div class="d-grid">
            <a href="{{ route('redirect.google') }}" class="btn btn-outline-gray-500 d-inline-flex align-items-center justify-content-center">
                <svg class="icon icon-xxs me-2" viewBox="0 0 48 48"><path fill="#EA4335" d="M24 9.5c3.5 0 6.6 1.2 9.1 3.6l6.8-6.8C35.8 2.4 30.3 0 24 0 14.6 0 6.5 5.4 2.6 13.2l7.9 6.1C12.4 13.6 17.7 9.5 24 9.5z"/><path fill="#4285F4" d="M46.5 24.5c0-1.6-.1-3.1-.4-4.5H24v9h12.7c-.6 3-2.3 5.5-4.8 7.2l7.6 5.9c4.4-4.1 7-10.1 7-17.6z"/><path fill="#FBBC05" d="M10.5 28.7A14.5 14.5 0 019.5 24c0-1.6.3-3.2.8-4.7l-7.9-6.1A24 24 0 000 24c0 3.9.9 7.5 2.6 10.8l7.9-6.1z"/><path fill="#34A853" d="M24 48c6.5 0 11.9-2.1 15.9-5.8l-7.6-5.9c-2.1 1.4-4.9 2.3-8.3 2.3-6.3 0-11.6-4.1-13.5-9.8l-7.9 6.1C6.5 42.6 14.6 48 24 48z"/></svg>
                Masuk dengan Google
            </a>
        </div>

        <div class="d-flex justify-content-center align-items-center mt-4">
            <span class="fw-normal">Belum punya akun? <a href="{{ route('auth.register') }}" class="fw-bold">Daftar sekarang</a></span>
        </div>
    </div>
@endsection
