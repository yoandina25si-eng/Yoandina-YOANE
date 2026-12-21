<div class="card h-100">
    @php($foto = $product->images->first())
    @if ($foto)
        <img src="{{ asset('storage/'.$foto->image_path) }}" alt="{{ $product->name }}" style="height:210px;object-fit:cover">
    @else
        <div class="product-placeholder">✿</div>
    @endif
    <div class="card-body">
        <div class="small muted">{{ $product->category->name ?? $product->category_name }}</div>
        <h6 class="mt-1">{{ $product->name }}</h6>
        <div class="fw-semibold" style="color:var(--rose)">Rp {{ number_format($product->price, 0, ',', '.') }}</div>
        @if ($product->stock <= 0)
            <span class="badge text-bg-secondary mt-2">Stok habis</span>
        @elseif ($product->stock <= 5)
            <span class="badge text-bg-warning mt-2">Sisa {{ $product->stock }}</span>
        @endif
    </div>
</div>
