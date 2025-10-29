<?php
$host = "localhost";
$user = "root";
$pass = "";
$db = "af_sneackers2";

$conexion = new mysqli($host, $user, $pass, $db);

if ($conexion->connect_error) {
    die("Error en la conexión: " . $conexion->connect_error);
}
?>
