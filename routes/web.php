<?php

use App\Http\Controllers\Auth\AuthController;
use App\Http\Controllers\Auth\PasswordController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\PelangganController;
use App\Http\Controllers\PertanyaanController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\UserController;
use App\Models\Product;
use Illuminate\Support\Facades\Route;

// HALAMAN PUBLIK
Route::get('/', function () {
    $products = Product::with('category')->latest()->take(8)->get();

    return view('guest.home', compact('products'));
})->name('home');

Route::get('/katalog', function () {
    $products = Product::with('category')
        ->when(request('category'), fn ($q, $c) => $q->where('category_id', $c))
        ->when(request('search'), fn ($q, $s) => $q->where('name', 'LIKE', "%{$s}%"))
        ->latest()
        ->paginate(12)
        ->withQueryString();

    return view('guest.katalog', [
        'products' => $products,
        'categories' => \App\Models\Category::orderBy('name')->get(),
    ]);
})->name('katalog');

// FORM PERTANYAAN (redirect + flash data)
Route::get('/pertanyaan', [PertanyaanController::class, 'create'])->name('pertanyaan.create');
Route::post('/pertanyaan', [PertanyaanController::class, 'store'])->name('pertanyaan.store');

// AUTENTIKASI (hanya untuk tamu)
Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLogin'])->name('auth.index');
    Route::post('/login', [AuthController::class, 'login'])->name('auth.login');
    Route::get('/register', [AuthController::class, 'showRegister'])->name('auth.register');
    Route::post('/register', [AuthController::class, 'register'])->name('auth.register.store');

    Route::get('/forgot-password', [PasswordController::class, 'showLinkRequestForm'])->name('password.request');
    Route::post('/forgot-password', [PasswordController::class, 'sendResetLinkEmail'])->name('password.email');
    Route::get('/reset-password/{token}', [PasswordController::class, 'showResetForm'])->name('password.reset');
    Route::post('/reset-password', [PasswordController::class, 'reset'])->name('password.update');
});

// LOGIN GOOGLE (Socialite)
Route::get('/auth/redirect-google', [AuthController::class, 'redirectToGoogle'])->name('redirect.google');
Route::get('/google/callback', [AuthController::class, 'handleGoogleCallback'])->name('google.callback');

Route::post('/logout', [AuthController::class, 'logout'])->middleware('checkislogin')->name('auth.logout');

// AREA ADMIN (login + role admin)
Route::middleware(['checkislogin', 'checkrole:admin'])
    ->prefix('admin')
    ->name('admin.')
    ->group(function () {
        Route::get('/', [DashboardController::class, 'index'])->name('dashboard');
        Route::get('/dashboard', fn () => redirect()->route('admin.dashboard'));

        Route::resource('user', UserController::class)->except(['show']);
        Route::resource('pelanggan', PelangganController::class)->except(['show']);
        Route::resource('products', ProductController::class)->except(['show']);

        Route::get('/categories', [CategoryController::class, 'index'])->name('categories.index');
        Route::post('/categories', [CategoryController::class, 'store'])->name('categories.store');
        Route::put('/categories/{id}', [CategoryController::class, 'update'])->name('categories.update');
        Route::delete('/categories/{id}', [CategoryController::class, 'destroy'])->name('categories.destroy');
    });

// AREA PELANGGAN (login + role pelanggan)
Route::middleware(['checkislogin', 'checkrole:pelanggan'])
    ->prefix('akun')
    ->name('akun.')
    ->group(function () {
        Route::get('/', fn () => view('guest.customer-dashboard'))->name('dashboard');
    });
