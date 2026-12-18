<?php
declare(strict_types=1);
// Ejemplos de práctica en PHP 8. Ninguna función modifica archivos.
function precio(int $centimos, int $porcentaje): int
{
    $importe = $centimos * (100 - $porcentaje) / 100;
    return (int) round($importe, 0, PHP_ROUND_HALF_UP);
}

$casos = [[1000,0,1000], [1000,20,800], [1000,50,500], [1000,100,0], [101,25,76], [101,50,51]];
foreach ($casos as [$precioInicial, $descuento, $esperado]) {
    if (precio($precioInicial, $descuento) !== $esperado) {
        throw new RuntimeException("Precio inesperado con descuento de $descuento %");
    }
}
$datos = [3, 5, 2];
$suma = 0;
foreach ($datos as $numero) {
    $suma += $numero;
}
if ($suma !== 10) {
    throw new RuntimeException("Error en el ejemplo de suma");
}
echo "OK PHP | 6 precios y suma con foreach\n";
