-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-10-2025 a las 01:57:14
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda_express`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellidos` varchar(50) NOT NULL,
  `documento` int(15) DEFAULT NULL,
  `telefono` int(15) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre`, `apellidos`, `documento`, `telefono`, `direccion`, `email`) VALUES
(39, 'ANDRES MAURICIO', 'HERNANDEZ TABARES', 13452477, 320456789, 'CALLE 43 -13 12', 'ANDRES32456@GMAIL.COM'),
(5643, 'ALEJANDRO', 'BERMUDEZ', 4567765, 2147483647, 'CARRERA 34 # 12 90', 'ALEJO.BER34@GMAIL.COM'),
(6754, 'jerson', 'estrada', 5469087, 321456789, 'diag 25#13 23', 'jerson32@gmail.com'),
(9876, 'CARLOS', 'SOTO GOMEZ', 1114457798, 2147483647, 'CALLE 21 # 12-90', 'SOTO@GMAIL.COM'),
(10987, 'MARIA', 'LOZANO', 24567952, 311675908, 'CALLE 21 # 12 43', 'MARIA_LOZANO@GMAIL.COM');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pedido` int(11) NOT NULL,
  `fecha_pago` date DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `Detalles` varchar(50) DEFAULT NULL,
  `total` decimal(10,0) DEFAULT NULL,
  `tarjeta_credito` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pedido`, `fecha_pago`, `id_producto`, `cantidad`, `Detalles`, `total`, `tarjeta_credito`) VALUES
(9, '2025-10-20', 87, 21, 'APPEL AIRPODS ', 2342908, 675490876),
(42, '2025-10-16', 1, 2, 'Barra De Sonido 2.0 Klip Xtreme Ksb-001, Bluetooth', 319000, 213213456),
(78, '2025-10-18', 3, 9, 'Drone DJI Mini 4 Pro Fly More Combo más 3 baterías', 3719000, 2147483647),
(122, '2025-10-15', 12, 3, 'MOUSE INALAMBRICO', 589000, 234123412),
(3349, '2025-10-02', 39, 2, 'computador portatil lenovo', 3657800, 2147483647);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_cliente`, `id_producto`, `cantidad`, `fecha`) VALUES
(1, 0, 0, 0, '0000-00-00'),
(2, 2336, 19, 1, '2025-10-18'),
(9, 28976, 42, 5, '2025-10-19'),
(12, 1234, 12, 3, '2025-10-15'),
(3456, 23, 39, 2, '2025-10-02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`) VALUES
(10, 'Camara Gopro Hero121 28gb kit Accesorio funda vidr', 'Lo que tienes que saber de este producto\r\nVideos con gran nivel de detalle gracias a su resolución 5', 3908876.00, 29),
(12, 'Drone DJI Mini 4 Pro Fly', 'Lo que tienes que saber de este producto\r\nCantidad de baterías incluidas: 3.\r\nResolución máxima de l', 1890987.00, 10),
(32, 'Dji Osmo Pocket Gen 3 Camara Portatil Creator', 'Lo que tienes que saber de este producto\r\nVideos con gran nivel de detalle gracias a su resolución 4', 3908654.00, 23),
(39, 'computador lenovo', 'portatil', 1678000.00, 10);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `documento` (`documento`),
  ADD KEY `idx_cliente_nombre` (`nombre`),
  ADD KEY `idx_cliente_email` (`email`),
  ADD KEY `idx_cliente_nombre_apellidos` (`nombre`,`apellidos`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `idx_pago_fecha` (`fecha_pago`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `idx_pedido_fecha` (`fecha`),
  ADD KEY `idx_pedidos_cliente_producto` (`id_cliente`,`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `idx_productos_nombre` (`nombre`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10988;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3350;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3457;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
