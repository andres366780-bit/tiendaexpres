<?php
require_once 'db.php';
$conn = db_connect();
$sql = "SELECT id_cliente, nombre, apellidos, email FROM cliente ORDER BY nombre LIMIT 200";
?>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <title>Clientes - Tienda Express</title>
  <link rel="stylesheet" href="assets/css/styles.css">
</head>
<body>
  <header><h1>Clientes</h1><nav><a href="index.php">Productos</a> | <a href="clientes.php">Clientes</a></nav></header>
  <main>
    <table class="tabla"><tr><th>Nombre</th><th>Email</th></tr>
    <?php
    if ($stmt = $conn->prepare($sql)) {
        $stmt->execute();
        $stmt->bind_result($id, $nombre, $apellidos, $email);
        while ($stmt->fetch()) {
            echo '<tr><td>'.htmlspecialchars($nombre.' '.$apellidos).'</td><td>'.htmlspecialchars($email).'</td></tr>';
        }
        $stmt->close();
    } else {
        echo '<tr><td colspan="2">No hay clientes.</td></tr>';
    }
    ?>
    </table>
  </main>
</body>
</html>
