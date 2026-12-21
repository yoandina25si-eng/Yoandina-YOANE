<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $title ?? 'Yoane | Fashion Brand' }}</title>
    <link rel="icon" type="image/png" href="{{ asset('assets/images/favicon.png') }}">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="{{ asset('assets/css/custom-style.css') }}?v={{ filemtime(public_path('assets/css/custom-style.css')) }}" rel="stylesheet">
    <style>
        :root{--ink:#29242a;--muted:#827780;--rose:#b66d82;--soft:#f8f1f3;--line:#eee5e8}
        body{background:#fffaf9;color:var(--ink);font-family:Inter,system-ui,-apple-system,Segoe UI,sans-serif}
        .navbar{background:#fff;border-bottom:1px solid var(--line)}
        .btn-rose{background:var(--rose);border-color:var(--rose);color:#fff}
        .btn-rose:hover{background:#98566b;color:#fff}
        .hero{background:linear-gradient(120deg,#f6e7eb,#fff8f4);border-radius:24px;padding:4rem 3rem}
        .muted{color:var(--muted)}
        .card{border:1px solid var(--line);border-radius:16px;overflow:hidden}
        .product-placeholder{height:210px;background:linear-gradient(145deg,#f4e3e8,#f9f1ed);display:grid;place-items:center;color:#a36c7d;font-size:3rem}
        .auth-card{max-width:480px;margin:4rem auto;background:#fff;border:1px solid var(--line);border-radius:20px;padding:2rem;box-shadow:0 12px 35px #4d25300c}
        footer{border-top:1px solid var(--line);color:var(--muted)}
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container py-2">
        <a href="{{ route('home') }}" aria-label="Yoane Fashion Brand"><img src="{{ asset('assets/images/logo.png') }}" alt="Yoane Fashion Brand" class="brand-logo"></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMain" aria-label="Buka menu"><span class="navbar-toggler-icon"></span></button>
        <div class="collapse navbar-collapse" id="navMain">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-3">
                <li class="nav-item"><a class="nav-link" href="{{ route('home') }}">Beranda</a></li>
                <li class="nav-item"><a class="nav-link" href="{{ route('katalog') }}">Katalog</a></li>
                <li class="nav-item"><a class="nav-link" href="{{ route('pertanyaan.create') }}">Tanya Kami</a></li>
                @auth
                    <li class="nav-item"><span class="badge rounded-pill text-bg-light border px-3 py-2">{{ auth()->user()->name }} · {{ auth()->user()->role === 'admin' ? 'Admin' : 'Pelanggan' }}</span></li>
                    @if (auth()->user()->role === 'admin')
                        <li class="nav-item"><a class="btn btn-sm btn-outline-secondary" href="{{ route('admin.dashboard') }}">Dashboard</a></li>
                    @else
                        <li class="nav-item"><a class="btn btn-sm btn-outline-secondary" href="{{ route('akun.dashboard') }}">Akun Saya</a></li>
                    @endif
                    <li class="nav-item"><form method="POST" action="{{ route('auth.logout') }}">@csrf<button class="btn btn-sm btn-rose">Keluar</button></form></li>
                @else
                    <li class="nav-item"><a class="nav-link" href="{{ route('auth.index') }}">Masuk</a></li>
                    <li class="nav-item"><a class="btn btn-sm btn-rose" href="{{ route('auth.register') }}">Daftar</a></li>
                @endauth
            </ul>
        </div>
    </div>
</nav>

@if (session('success') || session('error') || session('info'))
    <div class="container mt-3">
        @if (session('success'))<div class="alert alert-success alert-dismissible fade show">{{ session('success') }}<button class="btn-close" data-bs-dismiss="alert"></button></div>@endif
        @if (session('error'))<div class="alert alert-danger alert-dismissible fade show">{{ session('error') }}<button class="btn-close" data-bs-dismiss="alert"></button></div>@endif
        @if (session('info'))<div class="alert alert-info alert-dismissible fade show">{!! session('info') !!}<button class="btn-close" data-bs-dismiss="alert"></button></div>@endif
    </div>
@endif

@yield('content')

<footer class="mt-5 py-4">
    <div class="container text-center small">© {{ date('Y') }} Yoane Fashion Brand — Everyday style, made for you.</div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
