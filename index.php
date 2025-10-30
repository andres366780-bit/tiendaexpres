<?php
require_once 'db.php';
?>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <title>Tienda Express - Inicio</title>
  <link rel="stylesheet" href="assets/css/styles.css">
</head>
<body>
  <header>
    <h1>Tienda Express</h1>
    <nav><a href="index.php">Productos</a> | <a href="clientes.php">Clientes</a> | <a href="import.php">Import SQL</a></nav>
  </header>
  <main>
    <h2>Lista de productos</h2>
    <?php
    $conn = db_connect();
    $sql = "SELECT id_producto, nombre, precio, stock FROM productos ORDER BY nombre LIMIT 100";
    if ($stmt = $conn->prepare($sql)) {
        $stmt->execute();
        $stmt->bind_result($id, $nombre, $precio, $stock);
        echo '<table class="tabla"><tr><th>Producto</th><th>Precio</th><th>Stock</th></tr>';
        while ($stmt->fetch()) {
            echo '<tr><td>'.htmlspecialchars($nombre).'</td><td>$'.number_format($precio,2,',','.').'</td><td>'.intval($stock).'</td></tr>';
        }
        echo '</table>';
        $stmt->close();
    } else {
        echo '<p>No hay productos o error al consultar.</p>';
    }
    $conn->close();
    ?>
  </main>
  <footer>
    <p>&copy; Tienda Express</p>
  </footer>
</body>
</html>
