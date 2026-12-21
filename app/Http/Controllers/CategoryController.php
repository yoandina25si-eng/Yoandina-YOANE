<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class CategoryController extends Controller
{
    public function index()
    {
        $categories = DB::table('categories')
            ->leftJoin(
                'products',
                'categories.id',
                '=',
                'products.category_id'
            )
            ->select(
                'categories.id',
                'categories.name',
                'categories.slug',
                DB::raw('COUNT(products.id) as jumlah_produk')
            )
            ->groupBy(
                'categories.id',
                'categories.name',
                'categories.slug'
            )
            ->orderBy('categories.name')
            ->get();

        return view('admin.categories.index', compact('categories'));
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => 'required|string|max:255',
        ]);

        DB::table('categories')->insert([
            'name' => $data['name'],
            'slug' => $this->makeSlug($data['name']),
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return redirect()
            ->route('admin.categories.index')
            ->with('success', 'Kategori berhasil ditambahkan.');
    }

    public function update(Request $request, $id)
    {
        $data = $request->validate([
            'name' => 'required|string|max:255',
        ]);

        $exists = DB::table('categories')
            ->where('id', $id)
            ->exists();

        if (!$exists) {
            return redirect()
                ->route('admin.categories.index')
                ->with('error', 'Kategori tidak ditemukan.');
        }

        DB::table('categories')
            ->where('id', $id)
            ->update([
                'name' => $data['name'],
                'slug' => $this->makeSlug($data['name']),
                'updated_at' => now(),
            ]);

        return redirect()
            ->route('admin.categories.index')
            ->with('success', 'Kategori berhasil diperbarui.');
    }

    public function destroy($id)
    {
        $exists = DB::table('categories')
            ->where('id', $id)
            ->exists();

        if (!$exists) {
            return redirect()
                ->route('admin.categories.index')
                ->with('error', 'Kategori tidak ditemukan.');
        }

        DB::table('categories')
            ->where('id', $id)
            ->delete();

        return redirect()
            ->route('admin.categories.index')
            ->with('success', 'Kategori berhasil dihapus.');
    }

    private function makeSlug($name)
    {
        $base = Str::slug($name);
        $slug = $base;
        $counter = 1;

        while (
            DB::table('categories')
                ->where('slug', $slug)
                ->exists()
        ) {
            $slug = $base . '-' . $counter;
            $counter++;
        }

        return $slug;
    }

}
