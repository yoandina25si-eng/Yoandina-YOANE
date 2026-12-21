@php($p = $dataPelanggan ?? null)
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="first_name">Nama depan</label>
        <input type="text" name="first_name" id="first_name" class="form-control @error('first_name') is-invalid @enderror" value="{{ old('first_name', $p?->first_name) }}" required>
        @error('first_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="last_name">Nama belakang</label>
        <input type="text" name="last_name" id="last_name" class="form-control @error('last_name') is-invalid @enderror" value="{{ old('last_name', $p?->last_name) }}" required>
        @error('last_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="birthday">Tanggal lahir</label>
        <input type="date" name="birthday" id="birthday" max="{{ date('Y-m-d') }}" class="form-control @error('birthday') is-invalid @enderror" value="{{ old('birthday', $p?->birthday?->format('Y-m-d')) }}" required>
        @error('birthday')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="gender">Gender</label>
        <select name="gender" id="gender" class="form-select @error('gender') is-invalid @enderror" required>
            <option value="">Pilih gender</option>
            @foreach (['Male', 'Female'] as $g)
                <option value="{{ $g }}" @selected(old('gender', $p?->gender) === $g)>{{ $g }}</option>
            @endforeach
        </select>
        @error('gender')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
<div class="row">
    <div class="col-md-6 mb-3">
        <label for="email">Email</label>
        <input type="email" name="email" id="email" class="form-control @error('email') is-invalid @enderror" value="{{ old('email', $p?->email) }}" required>
        @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
    <div class="col-md-6 mb-3">
        <label for="phone">Nomor telepon</label>
        <input type="text" inputmode="numeric" name="phone" id="phone" maxlength="15" placeholder="081234567890" class="form-control @error('phone') is-invalid @enderror" value="{{ old('phone', $p?->phone) }}" required>
        @error('phone')<div class="invalid-feedback">{{ $message }}</div>@enderror
    </div>
</div>
