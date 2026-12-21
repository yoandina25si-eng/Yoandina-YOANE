<!-- Core -->
<script src="{{ asset('assets-admin/vendor/@popperjs/core/dist/umd/popper.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/bootstrap/dist/js/bootstrap.min.js') }}"></script>

<!-- Vendor JS -->
<script src="{{ asset('assets-admin/vendor/onscreen/dist/on-screen.umd.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/nouislider/distribute/nouislider.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/smooth-scroll/dist/smooth-scroll.polyfills.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/chartist/dist/chartist.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/chartist-plugin-tooltips/dist/chartist-plugin-tooltip.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/vanillajs-datepicker/dist/js/datepicker.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/sweetalert2/dist/sweetalert2.all.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/notyf/notyf.min.js') }}"></script>
<script src="{{ asset('assets-admin/vendor/simplebar/dist/simplebar.min.js') }}"></script>

<!-- Volt JS -->
<script src="{{ asset('assets-admin/js/volt.js') }}"></script>

<script>
    // Konfirmasi hapus: setiap form dengan class .form-hapus memunculkan dialog dulu
    document.querySelectorAll('form.form-hapus').forEach(function (form) {
        form.addEventListener('submit', function (e) {
            e.preventDefault();
            Swal.fire({
                title: 'Hapus data ini?',
                text: form.dataset.nama ? '"' + form.dataset.nama + '" akan dihapus.' : 'Data akan dihapus.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Ya, hapus',
                cancelButtonText: 'Batal',
                confirmButtonColor: '#E11D48'
            }).then(function (r) { if (r.isConfirmed) form.submit(); });
        });
    });
</script>
