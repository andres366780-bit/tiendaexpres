Tienda Express - Proyecto XAMPP
===============================
Estructura del proyecto:
- index.php        : Lista de productos
- clientes.php     : Lista de clientes
- db.php           : Conexión a la base de datos (ajusta credenciales)
- import/tienda_express.sql : Script SQL para crear tablas e índices
- assets/css/styles.css

Instrucciones:
1. Copia la carpeta 'tienda_express_xampp' dentro de htdocs (ej: C:\xampp\htdocs\).
2. Inicia Apache y MySQL en XAMPP.
3. Importa el SQL desde phpMyAdmin o consola:
   mysql -u root -p tienda_express < import/tienda_express.sql
4. Visita: http://localhost/tienda_express_xampp/index.php
