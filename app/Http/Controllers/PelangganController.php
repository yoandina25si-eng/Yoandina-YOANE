<?php

namespace App\Http\Controllers;

use App\Models\Pelanggan;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class PelangganController extends Controller
{
    private function rules(?int $id = null): array
    {
        return [
            'first_name' => ['required', 'string', 'max:100'],
            'last_name' => ['required', 'string', 'max:100'],
            'birthday' => ['required', 'date', 'before_or_equal:today'],
            'gender' => ['required', Rule::in(['Male', 'Female'])],
            'email' => ['required', 'email', 'max:255', Rule::unique('pelanggan', 'email')->ignore($id, 'pelanggan_id')],
            'phone' => ['required', 'numeric', 'digits_between:9,15'],
        ];
    }

    public function index(Request $request)
    {
        $filterableColumns = ['gender'];
        $searchableColumns = ['first_name', 'last_name', 'email', 'phone'];

        $data['dataPelanggan'] = Pelanggan::filter($request, $filterableColumns)
            ->search($request, $searchableColumns)
            ->orderBy('pelanggan_id')
            ->paginate(10)
            ->withQueryString();

        return view('admin.pelanggan.index', $data);
    }

    public function create()
    {
        return view('admin.pelanggan.create');
    }

    public function store(Request $request)
    {
        Pelanggan::create($request->validate($this->rules()));

        return redirect()->route('admin.pelanggan.index')->with('success', 'Penambahan data pelanggan berhasil!');
    }

    public function edit(string $id)
    {
        $data['dataPelanggan'] = Pelanggan::findOrFail($id);

        return view('admin.pelanggan.edit', $data);
    }

    public function update(Request $request, string $id)
    {
        $pelanggan = Pelanggan::findOrFail($id);
        $pelanggan->update($request->validate($this->rules((int) $id)));

        return redirect()->route('admin.pelanggan.index')->with('success', 'Perubahan data pelanggan berhasil disimpan!');
    }

    public function destroy(string $id)
    {
        Pelanggan::findOrFail($id)->delete();

        return redirect()->route('admin.pelanggan.index')->with('success', 'Data pelanggan berhasil dihapus!');
    }
}
