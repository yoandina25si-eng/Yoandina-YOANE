<?php
/**
 * File Integrity Checker
 * ------------------------------------------------------------------
 * Alat mandiri (TIDAK bootstrap Laravel) untuk mendeteksi apakah
 * file-file kritikal aplikasi berubah dari kondisi "bersih" awal —
 * misalnya karena disusupi malware/backdoor.
 *
 * Sengaja dibuat sebagai script PHP polos (bukan artisan command)
 * supaya tetap bisa dipercaya walau ada bagian framework/aplikasi
 * yang sudah disusupi (artisan command bisa saja di-hijack lewat
 * service provider yang jahat, script berdiri sendiri ini tidak).
 *
 * CARA PAKAI
 * ------------------------------------------------------------------
 *   1) Saat kondisi aplikasi masih diyakini bersih, rekam baseline:
 *
 *        php security/integrity-check.php baseline
 *
 *   2) Kapan pun mau mengecek apakah ada file yang berubah:
 *
 *        php security/integrity-check.php check
 *
 *   3) Lihat riwayat pengecekan sebelumnya:
 *
 *        php security/integrity-check.php log
 *
 * Baseline disimpan di security/integrity-baseline.json (JANGAN
 * dihapus/commit ke luar, dan idealnya di-backup di tempat lain
 * yang tidak bisa ditulisi web server, misal disalin manual ke USB
 * atau storage terpisah, supaya malware tidak bisa ikut mengubah
 * baseline-nya sekalian).
 */

error_reporting(E_ALL);
ini_set('display_errors', '1');

$projectRoot   = dirname(__DIR__);
$baselineFile  = __DIR__ . DIRECTORY_SEPARATOR . 'integrity-baseline.json';
$logFile       = __DIR__ . DIRECTORY_SEPARATOR . 'integrity-check.log';

/**
 * Daftar file yang dipantau. Tambahkan path relatif terhadap root
 * project di sini kalau mau memperluas cakupan (misal file
 * controller tertentu yang pernah diserang, dsb).
 */
$watchList = [
    // Inti framework Laravel — target umum backdoor karena jalan di
    // setiap request tapi jarang dibuka orang.
    'vendor/laravel/framework/src/Illuminate/Foundation/Application.php',

    // Entry point aplikasi.
    'public/index.php',
    'bootstrap/app.php',
    'bootstrap/providers.php',
    'artisan',

    // Dependency lock — kalau berubah tanpa kamu yang mengubah,
    // patut dicurigai ada package disusupi / ditambah diam-diam.
    'composer.json',
    'composer.lock',
];

function fail(string $msg): void
{
    fwrite(STDERR, "[ERROR] {$msg}\n");
    exit(1);
}

function relToAbs(string $root, string $rel): string
{
    return $root . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $rel);
}

function hashFile(string $absPath): ?array
{
    if (!is_file($absPath)) {
        return null;
    }

    return [
        'sha256' => hash_file('sha256', $absPath),
        'size'   => filesize($absPath),
        'mtime'  => date('Y-m-d H:i:s', filemtime($absPath)),
    ];
}

function appendLog(string $logFile, string $line): void
{
    $stamp = date('Y-m-d H:i:s');
    file_put_contents($logFile, "[{$stamp}] {$line}\n", FILE_APPEND | LOCK_EX);
}

function cmdBaseline(string $root, array $watchList, string $baselineFile, string $logFile): void
{
    $data = [
        'created_at' => date('Y-m-d H:i:s'),
        'files'      => [],
    ];

    $missing = [];

    foreach ($watchList as $rel) {
        $abs  = relToAbs($root, $rel);
        $info = hashFile($abs);

        if ($info === null) {
            $missing[] = $rel;
            continue;
        }

        $data['files'][$rel] = $info;
    }

    file_put_contents(
        $baselineFile,
        json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES) . "\n",
        LOCK_EX
    );

    echo "Baseline dibuat: {$baselineFile}\n";
    echo "Jumlah file direkam: " . count($data['files']) . "\n";

    if ($missing) {
        echo "\nPeringatan, file berikut tidak ditemukan (dilewati):\n";
        foreach ($missing as $rel) {
            echo "  - {$rel}\n";
        }
    }

    appendLog($logFile, "BASELINE dibuat ulang, " . count($data['files']) . " file direkam.");
}

function cmdCheck(string $root, string $baselineFile, string $logFile): void
{
    if (!is_file($baselineFile)) {
        fail("Baseline belum ada. Jalankan dulu: php security/integrity-check.php baseline");
    }

    $baseline = json_decode(file_get_contents($baselineFile), true);
    if (!is_array($baseline) || !isset($baseline['files'])) {
        fail("Baseline rusak / tidak valid: {$baselineFile}");
    }

    $changed = [];
    $okCount = 0;

    foreach ($baseline['files'] as $rel => $expected) {
        $abs     = relToAbs($root, $rel);
        $current = hashFile($abs);

        if ($current === null) {
            $changed[$rel] = 'MISSING (file tidak ditemukan / terhapus / dipindah)';
            continue;
        }

        if ($current['sha256'] !== $expected['sha256']) {
            $changed[$rel] = sprintf(
                'CHANGED (hash beda). baseline=%s...  sekarang=%s...  size %d -> %d  mtime %s -> %s',
                substr($expected['sha256'], 0, 12),
                substr($current['sha256'], 0, 12),
                $expected['size'],
                $current['size'],
                $expected['mtime'],
                $current['mtime']
            );
            continue;
        }

        $okCount++;
    }

    echo "Baseline dibuat pada : {$baseline['created_at']}\n";
    echo "Total file dipantau  : " . count($baseline['files']) . "\n";
    echo "Sesuai baseline (OK) : {$okCount}\n";
    echo "Bermasalah           : " . count($changed) . "\n\n";

    if (!$changed) {
        echo "AMAN. Tidak ada perubahan pada file yang dipantau.\n";
        appendLog($logFile, "CHECK: aman, tidak ada perubahan (" . count($baseline['files']) . " file dicek).");
        exit(0);
    }

    echo "!!! TERDETEKSI PERUBAHAN — file berikut tidak cocok dengan baseline:\n\n";
    foreach ($changed as $rel => $detail) {
        echo "  [!] {$rel}\n";
        echo "      {$detail}\n";
    }
    echo "\nJika perubahan ini memang kamu yang lakukan (mis. composer update,\n";
    echo "upgrade Laravel), rekam ulang baseline setelah kamu pastikan aman:\n";
    echo "  php security/integrity-check.php baseline\n";

    appendLog($logFile, "CHECK: TERDETEKSI PERUBAHAN pada " . count($changed) . " file -> " . implode(', ', array_keys($changed)));

    exit(2);
}

function cmdLog(string $logFile): void
{
    if (!is_file($logFile)) {
        echo "Belum ada riwayat pengecekan.\n";
        return;
    }

    echo file_get_contents($logFile);
}

$command = $argv[1] ?? '';

switch ($command) {
    case 'baseline':
        cmdBaseline($projectRoot, $watchList, $baselineFile, $logFile);
        break;

    case 'check':
        cmdCheck($projectRoot, $baselineFile, $logFile);
        break;

    case 'log':
        cmdLog($logFile);
        break;

    default:
        echo "Pemakaian:\n";
        echo "  php security/integrity-check.php baseline   # rekam kondisi file saat ini sebagai acuan\n";
        echo "  php security/integrity-check.php check      # bandingkan kondisi sekarang vs acuan\n";
        echo "  php security/integrity-check.php log        # lihat riwayat hasil pengecekan\n";
        exit(1);
}
