<?php
header('Content-Type: application/json');

$conn = new mysqli('localhost', 'root', '', 'af_sneackers2');

$email = $_POST['email'];
$password = $_POST['password'];

$sql = "SELECT * FROM usuarios WHERE email='$email'";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();
    if (password_verify($password, $user['password'])) {
        echo json_encode(['exito' => true, 'usuario' => $user]);
    } else {
        echo json_encode(['exito' => false]);
    }
} else {
    echo json_encode(['exito' => false]);
}

$conn->close();
?>
