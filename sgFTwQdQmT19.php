<?php

/**
 * Valida si una cadena tiene formato de correo electrónico válido
 * 
 * @param string $email El correo electrónico a validar
 * @return bool Retorna true si es válido, false en caso contrario
 */
function validarCorreo($email) {
    // Verifica que el email no esté vacío
    if (empty($email)) {
        return false;
    }
    
    // Usa la función filter_var de PHP para validar el formato del correo
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplos de uso
$emails = [
    "usuario@example.com",
    "invalido@",
    "test@dominio.es",
    "@dominio.com",
    "correo.válido+prueba@subdominio.example.org"
];

echo "Resultados de validación:\n";
foreach ($emails as $email) {
    $resultado = validarCorreo($email) ? "Válido" : "Inválido";
    echo "$email -> $resultado\n";
}

?>