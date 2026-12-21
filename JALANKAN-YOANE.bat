@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

rem Pakai: JALANKAN-YOANE.bat [port]   (default mulai dari 8000, otomatis pindah kalau terpakai)
set "START_PORT=%~1"
if "%START_PORT%"=="" set "START_PORT=8000"

rem Pilih PHP Laragon dengan versi tertinggi (proyek butuh PHP 8.4+)
set "PHP_EXE="
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "Get-ChildItem 'C:\laragon\bin\php\php-*\php.exe' -ErrorAction SilentlyContinue | Sort-Object { [version]($_.Directory.Name -replace '^php-(\d+\.\d+\.\d+).*','$1') } -Descending | Select-Object -First 1 -ExpandProperty FullName"`) do set "PHP_EXE=%%P"
if not exist "%PHP_EXE%" (
  echo PHP Laragon tidak ditemukan.
  echo Buka Laragon ^> Menu ^> Terminal, lalu jalankan perintah di README-JALANKAN.txt.
  pause
  exit /b 1
)

rem Cari port kosong mulai dari START_PORT (tidak mematikan server lain)
set "PORT="
for /f "usebackq delims=" %%N in (`powershell -NoProfile -Command "$p=%START_PORT%; while ((Get-NetTCPConnection -State Listen -LocalPort $p -ErrorAction SilentlyContinue) -or ((Test-NetConnection 127.0.0.1 -Port $p -WarningAction SilentlyContinue -InformationLevel Quiet))) { $p++ }; $p"`) do set "PORT=%%N"
if "%PORT%"=="" set "PORT=%START_PORT%"
if not "%PORT%"=="%START_PORT%" echo Port %START_PORT% sedang dipakai aplikasi lain, pindah otomatis ke port %PORT%.

rem Pastikan MySQL (XAMPP) hidup
powershell -NoProfile -Command "if (-not (Get-NetTCPConnection -State Listen -LocalPort 3306 -ErrorAction SilentlyContinue)) { Start-Process 'C:\xampp\mysql\bin\mysqld.exe' -ArgumentList '--defaults-file=C:\xampp\mysql\bin\my.ini','--standalone' -WindowStyle Hidden; Start-Sleep 6 }"

echo Menyiapkan database dan akun Admin Yoane...
"%PHP_EXE%" artisan migrate --seed --force
if errorlevel 1 (
  echo Gagal menjalankan migration. Pastikan MySQL hidup dan database "yoane" ada.
  pause
  exit /b 1
)

set "APP_URL=http://127.0.0.1:%PORT%"
echo.
echo Yoane berjalan di %APP_URL%
start "Yoane" %APP_URL%
"%PHP_EXE%" artisan serve --host=127.0.0.1 --port=%PORT%
