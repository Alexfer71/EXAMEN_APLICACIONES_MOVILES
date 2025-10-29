<?php
header('Content-Type: application/json');

$conn = new mysqli('localhost', 'root', '', 'af_sneackers2');

$nombre = $_POST['nombre'];
$email = $_POST['email'];
$password = password_hash($_POST['password'], PASSWORD_DEFAULT);

// Verificar si el email ya existe
$check = $conn->query("SELECT * FROM usuarios WHERE email='$email'");
if ($check->num_rows > 0) {
    echo json_encode(['exito' => false]);
    exit;
}

$sql = "INSERT INTO usuarios (nombre, email, password) VALUES ('$nombre', '$email', '$password')";
if ($conn->query($sql) === TRUE) {
    $id = $conn->insert_id;
    echo json_encode([
        'exito' => true,
        'usuario' => ['id' => $id, 'nombre' => $nombre, 'email' => $email]
    ]);
} else {
    echo json_encode(['exito' => false]);
}

$conn->close();
?>
