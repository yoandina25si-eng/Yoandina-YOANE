@php($p = $product ?? null)
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="name">Nama produk</label>
        <input type="text" name="name" id="name" value="{{ old('name', $p?->name) }}" class="form-control @error('name') is-invalid @enderror" required>
        @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="category_id">Kategori</label>
        <select name="category_id" id="category_id" class="form-select @error('category_id') is-invalid @enderror" required>
            <option value="">Pilih kategori</option>
            @foreach ($categories as $c)
                <option value="{{ $c->id }}" @selected(old('category_id', $p?->category_id) == $c->id)>{{ $c->name }}</option>
            @endforeach
        </select>
        @error('category_id')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="price">Harga (Rp)</label>
        <input type="number" min="0" step="1000" name="price" id="price" value="{{ old('price', isset($p) ? (int) $p->price : '') }}" class="form-control @error('price') is-invalid @enderror" required>
        @error('price')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="stock">Stok</label>
        <input type="number" min="0" name="stock" id="stock" value="{{ old('stock', $p?->stock ?? 0) }}" class="form-control @error('stock') is-invalid @enderror" required>
        @error('stock')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="mb-3">
    <label for="images">Foto produk {{ $p ? '(tambah foto baru)' : '(maks. 5 file, 2 MB)' }}</label>
    <input type="file" name="images[]" id="images" multiple accept="image/png,image/jpeg,image/webp" class="form-control @error('images') is-invalid @enderror @error('images.*') is-invalid @enderror" {{ $p ? '' : 'required' }}>
    @error('images')<div class="invalid-feedback">{{ $message }}</div>@enderror
    @error('images.*')<div class="invalid-feedback">{{ $message }}</div>@enderror
    @if ($p && $p->images->count())
        <div class="d-flex flex-wrap gap-2 mt-3">
            @foreach ($p->images as $img)
                <img src="{{ asset('storage/'.$img->image_path) }}" alt="{{ $p->name }}" class="rounded border" style="height:80px;width:80px;object-fit:cover">
            @endforeach
        </div>
    @endif
</div>
