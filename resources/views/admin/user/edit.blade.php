@extends('layouts.admin.app')

@section('title', 'Edit User')

@section('content')
<div class="py-4">
    <nav aria-label="breadcrumb" class="d-none d-md-inline-block">
        <ol class="breadcrumb breadcrumb-dark breadcrumb-transparent">
            <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="{{ route('admin.user.index') }}">User</a></li>
            <li class="breadcrumb-item active">Edit Data</li>
        </ol>
    </nav>
    <h1 class="h4">Edit User</h1>
</div>
<div class="card border-0 shadow mb-4"><div class="card-body">
    <form action="{{ route('admin.user.update', $user->id) }}" method="POST">
        @csrf
        @method('PUT')
        @include('admin.user._form')
        <div class="mt-3">
            <button type="submit" class="btn btn-info">Simpan Perubahan</button>
            <a href="{{ route('admin.user.index') }}" class="btn btn-outline-gray-600">Batal</a>
        </div>
    </form>
</div></div>
@endsection
