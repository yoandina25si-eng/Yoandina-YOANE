<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Pelanggan;
use App\Models\Product;
use App\Models\User;

class DashboardController extends Controller
{
    public function index()
    {
        $data = [
            'productCount' => Product::count(),
            'userCount' => User::count(),
            'pelangganCount' => Pelanggan::count(),
            'totalStock' => (int) Product::sum('stock'),
            'stockValue' => (float) Product::selectRaw('COALESCE(SUM(price * stock), 0) as total')->value('total'),
            'categories' => Category::withCount('products')->orderByDesc('products_count')->get(),
            'latestPelanggan' => Pelanggan::latest('pelanggan_id')->take(5)->get(),
            'lowStock' => Product::where('stock', '<=', 5)->orderBy('stock')->take(5)->get(),
        ];

        return view('admin.dashboard', $data);
    }
}
