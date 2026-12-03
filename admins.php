<?php
$paginas = fn(string $rol) => array_filter(rutas(), fn($r) => !empty($r['menu']) && empty($r['comun']) && in_array($rol, $r['roles'], true));
if (es_post()) {
    if ($accion === 'alta') {
        $c = mb_strtolower(texto('correo', 150));
        if (!filter_var($c, FILTER_VALIDATE_EMAIL)) { throw new Aviso('Ese correo no es válido.'); }
        $n = texto('nombre', 120);
        $rol = opcion('rol', ['vinculacion', 'administracion']);
        $k = transaccion(function () use ($n, $c, $rol) {
            q('INSERT INTO usuarios (nombre, correo, clave, rol) VALUES (?,?,?,?)', [$n, $c, password_hash(bin2hex(random_bytes(20)), PASSWORD_DEFAULT), $rol]);
            $id = (int) db()->lastInsertId();
            auditar('Alta de administrador', "$n ($rol)");
            alerta('Nueva cuenta administrativa', 'media', "$n ($rol), creada por " . usuario()['nombre'], yo());
            return clave_temporal($id);
        });
        ir('admins', aviso_clave($n, $c, $k));
    }
    $a = fila("SELECT * FROM usuarios WHERE id=? AND rol IN ('vinculacion','administracion')", [entero('id', 1)]) ?? throw new Aviso('No existe esa cuenta.');
    if ($accion === 'clave') {
        confirmar_clave();
        $k = clave_temporal((int) $a['id']);
        auditar('Contraseña temporal creada', $a['nombre']);
        alerta('Contraseña temporal creada', 'media', "Para {$a['nombre']}, por " . usuario()['nombre'], (int) $a['id']);
        ir('admins', aviso_clave($a['nombre'], $a['correo'], $k));
    }
    if ($accion === 'estado') {
        q('UPDATE usuarios SET activo=1-activo WHERE id=?', [$a['id']]);
        auditar($a['activo'] ? 'Baja de administrador' : 'Reactivación de administrador', $a['nombre']);
    } elseif ($accion === 'permisos') {
        $p = array_values(array_intersect(array_keys($paginas($a['rol'])), (array) ($_POST['p'] ?? [])));
        q('UPDATE usuarios SET permisos=? WHERE id=?', [json_encode($p), $a['id']]);
        alerta('Cambio de permisos', 'media', 'Cuenta: ' . $a['nombre'], yo());
        auditar('Cambio de permisos', $a['nombre'] . ': ' . implode(', ', $p));
    }
    ir('admins', 'Cambios guardados.');
}
$administradores = filas("SELECT * FROM usuarios WHERE rol IN ('vinculacion','administracion') ORDER BY nombre");
