<?php
// Uso: php reiniciar.php            -> deja el portal en blanco (guarda un respaldo antes y pide confirmación)
//      php reiniciar.php --si-falta -> solo prepara el portal si la base está vacía
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { exit('Solo desde la terminal.'); }
require __DIR__ . '/app/nucleo.php';
require __DIR__ . '/app/actualizar_bd.php';

$bd = cfg('DB_NAME', 'plataforma_escolar');
if (!preg_match('/^\w+$/', $bd)) { exit("DB_NAME no válido\n"); }
try {
    (new PDO('mysql:host=' . cfg('DB_HOST', '127.0.0.1') . ';port=' . cfg('DB_PORT', '3306'), cfg('DB_USER', 'root'), cfg('DB_PASS')))->exec("CREATE DATABASE IF NOT EXISTS `$bd` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
} catch (PDOException) { /* en hosting la base se crea desde cPanel */ }
$tablas = array_column(filas("SELECT table_name AS t FROM information_schema.tables WHERE table_schema=DATABASE() AND table_type='BASE TABLE'"), 't');
if (in_array('--si-falta', $argv, true)) {
    if ($tablas) { exit(0); }
    if (!stream_isatty(STDIN)) { exit("El portal está vacío. Escribe: php reiniciar.php\n"); }
}

function preguntar(string $texto, callable $bien, bool $oculto = false): string
{
    $tty = $oculto && DIRECTORY_SEPARATOR === '/' && stream_isatty(STDIN);
    while (true) {
        echo $texto . ': ';
        if ($tty) { shell_exec('stty -echo < /dev/tty'); }
        $l = fgets(STDIN);
        if ($tty) { shell_exec('stty echo < /dev/tty'); echo "\n"; }
        if ($l === false) { exit("\nCancelado. No se cambió nada.\n"); }
        $v = $oculto ? rtrim($l, "\r\n") : trim($l);
        $error = $bien($v);
        if ($error === '') { return $v; }
        echo "  $error\n";
    }
}
$correo = fn(string $v) => !filter_var($v, FILTER_VALIDATE_EMAIL) || mb_strlen($v) > 150 || str_ends_with(mb_strtolower($v), '@ejemplo.test') ? 'Escribe un correo válido que no sea de prueba.' : '';
$clave = fn(string $v) => strlen($v) < 12 || strlen($v) > 72 || !preg_match('/\pL/u', $v) || !preg_match('/\d/', $v) ? 'Usa de 12 a 72 caracteres, con letras y números.' : '';

echo "Vas a dejar el portal en blanco con dos cuentas: Coordinación y Emergencia.\n";
if ($tablas) { echo "Se quitarán todos los usuarios, tareas, calificaciones, documentos y saldos. Antes se guarda un respaldo.\n"; }
$n = preguntar('Tu nombre', fn($v) => $v === '' || mb_strlen($v) > 120 ? 'Escribe tu nombre.' : '');
$c1 = mb_strtolower(preguntar('Tu correo', $correo));
$k1 = preguntar('Tu contraseña (no se ve al escribir)', $clave, true);
preguntar('Repítela', fn($v) => $v === $k1 ? '' : 'No coincide.', true);
$c2 = mb_strtolower(preguntar('Correo de emergencia', fn($v) => $correo($v) ?: (mb_strtolower($v) === $c1 ? 'Debe ser distinto al tuyo.' : '')));
$k2 = preguntar('Contraseña de emergencia', fn($v) => $clave($v) ?: ($v === $k1 ? 'Debe ser distinta a la tuya.' : ''), true);
preguntar('Repítela', fn($v) => $v === $k2 ? '' : 'No coincide.', true);
$p = preguntar('Nombre del periodo, por ejemplo Enero-Junio 2027', fn($v) => $v === '' || mb_strlen($v) > 40 ? 'Escribe de 1 a 40 letras.' : '');

if ($tablas) {
    $r = trim((string) preguntar('Para continuar escribe BORRAR', fn($v) => ''));
    if ($r !== 'BORRAR') { exit("Cancelado. No se cambió nada.\n"); }
    $dir = RAIZ . '/storage/respaldos';
    if (!is_dir($dir)) { mkdir($dir, 0750, true); }
    exec(escapeshellarg(PHP_BINARY) . ' ' . escapeshellarg(RAIZ . '/cron/respaldo.php'), $sal, $rc);
    $sql = $dir . '/' . trim((string) end($sal));
    if ($rc !== 0 || !$sal || !is_file($sql) || !str_contains((string) file_get_contents($sql, false, null, -60), 'FOREIGN_KEY_CHECKS=1')) { exit("No se pudo respaldar. No se cambió nada.\n"); }
    // Nombre aparte, para que la limpieza de respaldos viejos no lo borre.
    $base = $dir . '/antes-de-vaciar-' . date('Y-m-d_His');
    mkdir($base, 0750);
    rename($sql, "$base/base.sql.guardado");
    foreach (['entregas', 'documentos', 'correos'] as $x) {
        if (!is_dir(RAIZ . "/storage/$x")) { continue; }
        mkdir("$base/$x", 0750);
        foreach (glob(RAIZ . "/storage/$x/*") as $f) {
            if (is_file($f) && !rename($f, "$base/$x/" . basename($f))) { exit("No se pudo mover un archivo. La base no cambió. Lo movido está en storage/respaldos.\n"); }
        }
    }
    db()->exec('SET FOREIGN_KEY_CHECKS=0');
    foreach ($tablas as $t) { db()->exec("DROP TABLE `$t`"); }
    db()->exec('SET FOREIGN_KEY_CHECKS=1');
}
foreach (array_filter(array_map('trim', explode(";\n", str_replace("\r", '', file_get_contents(RAIZ . '/database/esquema.sql'))))) as $s) { db()->exec($s); }
actualizar_bd();
q('INSERT INTO periodos (nombre, activo) VALUES (?,1)', [$p]);
for ($h = 7; $h < 15; $h++) { q('INSERT INTO bloques (inicio, fin) VALUES (?,?)', ["$h:00", ($h + 1) . ':00']); }
foreach ([[$n, $c1, $k1, 'coordinador'], ['Emergencia', $c2, $k2, 'emergencia']] as [$a, $b, $k, $rol]) {
    q('INSERT INTO usuarios (nombre, correo, clave, rol) VALUES (?,?,?,?)', [$a, $b, password_hash($k, PASSWORD_DEFAULT), $rol]);
}
q("REPLACE INTO sistema (clave, valor) VALUES ('coordinadores', '1')");
echo "\nListo. El portal está en blanco. Entra con $c1\n";
if ($tablas) { echo 'Respaldo: storage/respaldos/' . basename($base) . "\n"; }