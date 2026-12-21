<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\Rules\Password;
use Laravel\Socialite\Facades\Socialite;

class AuthController extends Controller
{
    public function showLogin()
    {
        if (Auth::check()) {
            return $this->redirectByRole();
        }

        return view('auth.login');
    }

    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        if (! Auth::attempt($credentials, $request->boolean('remember'))) {
            return back()
                ->withErrors(['email' => 'Email atau password yang kamu masukkan salah.'])
                ->onlyInput('email');
        }

        $request->session()->regenerate();
        // Data tambahan di session (terpisah dari status login)
        session(['last_login' => now()->translatedFormat('d M Y, H:i')]);

        return $this->redirectByRole(true);
    }

    public function showRegister()
    {
        if (Auth::check()) {
            return $this->redirectByRole();
        }

        return view('auth.register');
    }

    public function register(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'email' => ['required', 'email', 'max:255', 'unique:users,email'],
            'password' => ['required', 'confirmed', Password::min(8)],
        ]);

        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
            'role' => 'pelanggan',
        ]);

        Auth::login($user);
        $request->session()->regenerate();
        session(['last_login' => now()->translatedFormat('d M Y, H:i')]);

        return redirect()->route('home')->with('success', 'Registrasi berhasil. Selamat datang di Yoane!');
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('auth.index')->with('success', 'Kamu berhasil logout.');
    }

    public function redirectToGoogle()
    {
        if (! config('services.google.client_id')) {
            return redirect()->route('auth.index')
                ->with('error', 'Login Google belum dikonfigurasi (isi GOOGLE_CLIENT_ID dan GOOGLE_CLIENT_SECRET di .env).');
        }

        return Socialite::driver('google')->redirect();
    }

    public function handleGoogleCallback(Request $request)
    {
        try {
            $googleUser = Socialite::driver('google')->user();
        } catch (\Throwable $e) {
            return redirect()->route('auth.index')->with('error', 'Login dengan Google gagal. Silakan coba lagi.');
        }

        $user = User::firstOrCreate(
            ['email' => $googleUser->getEmail()],
            [
                'name' => $googleUser->getName() ?: Str::before($googleUser->getEmail(), '@'),
                'password' => Hash::make(Str::random(32)),
                'role' => 'pelanggan',
            ]
        );

        Auth::login($user, true);
        $request->session()->regenerate();
        session(['last_login' => now()->translatedFormat('d M Y, H:i')]);

        return $this->redirectByRole(true);
    }

    private function redirectByRole(bool $intended = false)
    {
        $route = Auth::user()->role === 'admin' ? route('admin.dashboard') : route('home');

        return $intended ? redirect()->intended($route) : redirect($route);
    }
}
