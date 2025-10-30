<?php
// Página para descargar el archivo SQL y mostrar instrucciones de importación
?>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <title>Importar SQL - Tienda Express</title>
  <link rel="stylesheet" href="assets/css/styles.css">
</head>
<body>
  <header><h1>Importar base de datos</h1></header>
  <main>
    <p>Descarga el archivo SQL y luego impórtalo en <strong>phpMyAdmin</strong> o ejecuta desde consola:</p>
    <pre>mysql -u root -p tienda_express &lt; import/tienda_express.sql</pre>
    <p><a href="import/tienda_express.sql" download>Descargar SQL (import/tienda_express.sql)</a></p>
  </main>
</body>
</html>
