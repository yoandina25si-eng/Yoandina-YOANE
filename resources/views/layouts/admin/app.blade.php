<!DOCTYPE html>
<html lang="id">
<head>
    @include('layouts.admin.css')
</head>
<body>
    @include('layouts.admin.sidebar')

    <main class="content">
        @include('layouts.admin.header')

        @include('layouts.admin.alert')

        @yield('content')

        @include('layouts.admin.footer')
    </main>

    @include('layouts.admin.js')
    @stack('scripts')
</body>
</html>
