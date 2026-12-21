@php($u = $user ?? null)
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="name">Nama</label>
        <input type="text" name="name" id="name" class="form-control @error('name') is-invalid @enderror" value="{{ old('name', $u?->name) }}" required>
        @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="email">Email</label>
        <input type="email" name="email" id="email" class="form-control @error('email') is-invalid @enderror" value="{{ old('email', $u?->email) }}" required>
        @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="role">Peran</label>
        <select name="role" id="role" class="form-select @error('role') is-invalid @enderror" required>
            <option value="">Pilih peran</option>
            @foreach ($roles as $r)
                <option value="{{ $r }}" @selected(old('role', $u?->role) === $r)>{{ ucfirst($r) }}</option>
            @endforeach
        </select>
        @error('role')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="password">Password {{ $u ? '(kosongkan jika tidak diubah)' : '' }}</label>
        <input type="password" name="password" id="password" class="form-control @error('password') is-invalid @enderror" {{ $u ? '' : 'required' }}>
        @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="password_confirmation">Konfirmasi password</label>
        <input type="password" name="password_confirmation" id="password_confirmation" class="form-control" {{ $u ? '' : 'required' }}>
    </div>
</div>
