-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-11-2026 a las 00:46:18
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `lume`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria`
--

CREATE TABLE `auditoria` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `modulo` varchar(50) NOT NULL,
  `accion` varchar(100) NOT NULL,
  `detalle` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auditoria`
--

INSERT INTO `auditoria` (`id`, `usuario_id`, `modulo`, `accion`, `detalle`, `ip_address`, `fecha`) VALUES
(1, 1, 'Sistema', 'Instalación', 'Base de datos lume creada con éxito', NULL, '2026-11-19 07:48:15'),
(3, 1, 'Autenticación', 'Inicio de sesión', 'Usuario admin@lume.mx inició sesión con éxito', '127.0.0.1', '2026-11-19 08:00:08'),
(4, 1, 'Autenticación', 'Inicio de sesión', 'Usuario admin@lume.mx inició sesión con éxito', '127.0.0.1', '2026-11-19 08:00:37'),
(5, 1, 'Autenticación', 'Inicio de sesión', 'Usuario admin@lume.mx inició sesión con éxito', '127.0.0.1', '2026-11-19 08:00:51'),
(6, 1, 'Autenticación', 'Inicio de sesión', 'Usuario admin@lume.mx inició sesión con éxito', '127.0.0.1', '2026-11-19 08:01:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos`
--

CREATE TABLE `carritos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_creacion` datetime DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito_detalles`
--

CREATE TABLE `carrito_detalles` (
  `id` int(11) NOT NULL,
  `carrito_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL CHECK (`cantidad` > 0),
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `ciudad` varchar(100) DEFAULT NULL,
  `estado_provincia` varchar(100) DEFAULT NULL,
  `codigo_postal` varchar(10) DEFAULT NULL,
  `direccion_predeterminada` text DEFAULT NULL,
  `aroma_favorito` varchar(100) DEFAULT NULL,
  `total_pedidos` int(11) DEFAULT 0,
  `calificacion_promedio` decimal(3,1) DEFAULT 5.0,
  `es_frecuente` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `usuario_id`, `apellidos`, `ciudad`, `estado_provincia`, `codigo_postal`, `direccion_predeterminada`, `aroma_favorito`, `total_pedidos`, `calificacion_promedio`, `es_frecuente`) VALUES
(1, 4, 'Gómez', 'León', 'Guanajuato', '37000', 'Calle Madero 420, Col. Centro', 'Vainilla & Ámbar', 2, 5.0, 1),
(2, 5, 'Ruíz', 'Guadalajara', 'Jalisco', '44100', 'Av. Vallarta 1540, Col. Americana', 'Lavanda Serena', 1, 4.5, 0),
(3, 6, 'Fernández', 'Ciudad de México', 'CDMX', '06700', 'Colima 230, Col. Roma Norte', 'Rosa & Peonía', 1, 4.0, 0),
(4, 7, 'Morales', 'León', 'Guanajuato', '37160', 'Paseo del Moral 890, Col. Jardines del Moral', 'Cítricos & Bergamota', 1, 5.0, 0),
(5, 1, 'Ruiz', 'ÑEon', 'Gtl', '37004', 'de las vigas', 'Cítricas', 0, 5.0, 0),
(6, 8, 'Ruiz Gonzalez', 'León', 'Gto.', '37480', 'de las vigas 115', 'Fresco', 0, 5.0, 0),
(7, 11, 'Ruizq', 'León', 'Gto.', '37480', 'de las vigas 115', 'Fresco', 0, 5.0, 0),
(8, 12, 'Fernandez', 'León', 'Gto.', '37480', 'de las vigas 115', 'Dulce', 0, 5.0, 0),
(9, 13, 'garcia', 'León', 'Gto.', '37480', 'de las vigas 115', 'Cítrico', 0, 5.0, 0),
(10, 14, 'Ruiz Gonzalez', 'León', 'Gto.', '37480', 'de las vigas 115', 'Cítrico', 0, 5.0, 0),
(11, 15, 'Garcia', 'León', 'Gto.', '37480', 'de las vigas 115', 'Amaderado', 0, 5.0, 0),
(12, 16, 'Rangel', 'León', 'Gto.', '37480', 'de las vigas 115', 'Cítrico', 0, 5.0, 0),
(13, 17, 'Ruiz Gonzalez', 'León', 'Gto.', '37480', 'de las vigas 115', 'Floral', 0, 5.0, 0),
(14, 18, 'Mena', 'León', 'Gto.', '37480', 'de las vigas 115', 'Fresco', 0, 5.0, 0),
(15, 19, 'Ruiz Gonzalez', 'León', 'Gto.', '37480', 'de las vigas 115', 'Dulce', 0, 5.0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `folio` varchar(30) NOT NULL,
  `proveedor_id` int(11) NOT NULL,
  `fecha_compra` date NOT NULL,
  `costo_envio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('Pendiente de recepción','Recibida','Cancelada') DEFAULT 'Pendiente de recepción',
  `observaciones` text DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `compras`
--

INSERT INTO `compras` (`id`, `folio`, `proveedor_id`, `fecha_compra`, `costo_envio`, `subtotal`, `total`, `estado`, `observaciones`, `usuario_id`, `fecha_registro`) VALUES
(1, 'COM-001', 1, '2026-11-03', 0.00, 600.00, 600.00, 'Recibida', 'Cera de soya 5 kg para stock', 1, '2026-11-19 07:48:15'),
(2, 'COM-002', 2, '2026-11-03', 0.00, 500.00, 500.00, 'Recibida', 'Esencias aromáticas 500 ml', 1, '2026-11-19 07:48:15'),
(3, 'COM-003', 3, '2026-11-06', 0.00, 300.00, 300.00, 'Recibida', 'Mechas de algodón 100 pzas', 1, '2026-11-19 07:48:15'),
(4, 'COM-004', 4, '2026-11-10', 0.00, 1400.00, 1400.00, 'Recibida', 'Recipientes de vidrio 50 pzas', 1, '2026-11-19 07:48:15'),
(5, 'COM-000005', 1, '2026-11-19', 20.00, 240.00, 260.00, 'Recibida', NULL, 1, '2026-11-19 09:13:50'),
(6, 'COM-000006', 5, '2026-11-19', 250.00, 20000.00, 20250.00, 'Recibida', 'ninguna', 1, '2026-11-19 09:18:56'),
(7, 'COM-000007', 6, '2026-11-19', 50.00, 26000.00, 26050.00, 'Recibida', NULL, 1, '2026-11-19 09:36:11'),
(8, 'COM-000008', 5, '2026-11-19', 12.00, 782.00, 794.00, 'Recibida', NULL, 1, '2026-11-19 09:43:15'),
(9, 'COM-000009', 6, '2026-11-19', 11.00, 28659.00, 28670.00, 'Recibida', NULL, 1, '2026-11-19 09:44:15'),
(10, 'COM-000010', 2, '2026-11-19', 12.00, 4920.00, 4932.00, 'Recibida', NULL, 1, '2026-11-19 09:48:55'),
(11, 'COM-000011', 2, '2026-11-19', 11.98, 20000.00, 20011.98, 'Recibida', NULL, 1, '2026-11-19 09:49:48'),
(12, 'COM-000012', 4, '2026-11-19', 15.00, 124999.98, 125014.98, 'Recibida', NULL, 1, '2026-11-19 20:35:25'),
(13, 'COM-000013', 2, '2026-11-21', 12.00, 50000.00, 50012.00, 'Recibida', NULL, 1, '2026-11-21 08:46:42'),
(14, 'COM-000014', 3, '2026-11-22', 22.00, 276.00, 298.00, 'Recibida', '', 1, '2026-11-22 15:16:19'),
(15, 'COM-000015', 9, '2026-11-23', 121.99, 13320.00, 13441.99, 'Recibida', '', 1, '2026-11-23 12:43:24'),
(16, 'COM-000016', 3, '2026-11-23', 123.00, 14808.00, 14931.00, 'Recibida', '', 1, '2026-11-23 12:44:24'),
(17, 'COM-000017', 2, '2026-11-23', 12.00, 5000.00, 5012.00, 'Recibida', '', 1, '2026-11-23 23:32:29'),
(18, 'COM-000018', 2, '2026-11-23', 11.00, 421.00, 432.00, 'Recibida', '', 1, '2026-11-23 23:36:43'),
(19, 'COM-000019', 2, '2026-11-23', 0.00, 111.00, 111.00, 'Recibida', '', 1, '2026-11-23 23:37:19'),
(20, 'COM-000020', 2, '2026-11-23', 0.00, 111.00, 111.00, 'Recibida', '', 1, '2026-11-23 23:37:33'),
(21, 'COM-NUEVOS-1', 1, '2026-11-24', 0.00, 3084.00, 3084.00, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(22, 'COM-NUEVOS-2', 2, '2026-11-24', 0.00, 4256.00, 4256.00, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(23, 'COM-NUEVOS-3', 3, '2026-11-24', 0.00, 1200.00, 1200.00, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(24, 'COM-NUEVOS-4', 4, '2026-11-24', 0.00, 1398.24, 1398.24, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(25, 'COM-NUEVOS-5', 5, '2026-11-24', 0.00, 750.00, 750.00, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(26, 'COM-NUEVOS-6', 6, '2026-11-24', 0.00, 3680.00, 3680.00, 'Recibida', 'SIMULACION ACADEMICA', 1, '2026-11-24 17:45:24'),
(28, 'COM-000028', 2, '2026-11-24', 0.00, 300.00, 300.00, 'Recibida', 'Estaba caro', 1, '2026-11-24 18:10:49'),
(29, 'COM-000029', 1, '2026-11-24', 100.00, 600.00, 700.00, 'Recibida', '', 1, '2026-11-24 19:26:25'),
(30, 'COM-000030', 2, '2026-11-24', 100.00, 4000.00, 4100.00, 'Recibida', '', 1, '2026-11-24 19:35:52'),
(31, 'COM-000031', 4, '2026-11-24', 122.00, 46.00, 168.00, 'Recibida', '', 1, '2026-11-24 19:36:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras_nuevas_lume`
--

CREATE TABLE `compras_nuevas_lume` (
  `material` varchar(150) NOT NULL,
  `proveedor_id` int(11) NOT NULL,
  `cantidad` decimal(12,3) NOT NULL,
  `unidad` varchar(5) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `compras_nuevas_lume`
--

INSERT INTO `compras_nuevas_lume` (`material`, `proveedor_id`, `cantidad`, `unidad`, `precio_unitario`) VALUES
('Aceite cosmetico', 2, 500.000, 'g', 1.20),
('Blister wax melts', 6, 50.000, 'pza', 8.00),
('Bolsas y dosificador DIY', 6, 30.000, 'pza', 8.00),
('Caja kraft escultorica', 6, 50.000, 'pza', 12.00),
('Caja kraft y relleno DIY', 6, 30.000, 'pza', 45.00),
('Caja y proteccion masaje', 6, 30.000, 'pza', 18.00),
('Cera APF', 1, 5.000, 'kg', 139.80),
('Cera BPF', 1, 10.000, 'kg', 149.00),
('Cinta y sello juego', 6, 50.000, 'pza', 2.00),
('Colorante escultorico porcion', 2, 100.000, 'pza', 1.00),
('Colorante melts porcion', 2, 100.000, 'pza', 0.50),
('Esencia concentrada citrica', 2, 0.250, 'L', 824.00),
('Esencia premium DIY', 2, 200.000, 'ml', 5.00),
('Etiquetas LUME nuevas presentaciones', 5, 300.000, 'pza', 2.50),
('Fragancia dermica', 2, 100.000, 'g', 12.00),
('Manteca cosmetica', 2, 1000.000, 'g', 1.10),
('Manual y etiquetas DIY', 6, 30.000, 'pza', 5.00),
('Mezcla APF/estearina', 1, 5.000, 'kg', 179.00),
('Pabilo cortado de 20 cm', 3, 300.000, 'pza', 0.50),
('Pabilo de algodon individual', 3, 100.000, 'pza', 1.50),
('Pabilos y centradores kit', 3, 30.000, 'pza', 30.00),
('Proteccion escultorica porcion', 6, 50.000, 'pza', 4.00),
('Proteccion y sello melts', 6, 50.000, 'pza', 2.00),
('Recipiente para vela de masaje', 4, 24.000, 'pza', 25.00),
('Vaso Monaco 140 ml', 4, 48.000, 'pza', 16.63);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra_detalles`
--

CREATE TABLE `compra_detalles` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `cantidad` decimal(10,3) NOT NULL,
  `unidad` enum('g','kg','ml','L','pza') NOT NULL,
  `cantidad_en_base` decimal(12,3) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `compra_detalles`
--

INSERT INTO `compra_detalles` (`id`, `compra_id`, `material_id`, `cantidad`, `unidad`, `cantidad_en_base`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 1, 5.000, 'kg', 5000.000, 120.00, 600.00),
(2, 2, 2, 500.000, 'ml', 500.000, 1.00, 500.00),
(3, 3, 3, 100.000, 'pza', 100.000, 3.00, 300.00),
(4, 4, 4, 50.000, 'pza', 50.000, 28.00, 1400.00),
(5, 5, 1, 2.000, 'kg', 2000.000, 120.00, 240.00),
(6, 6, 5, 200.000, 'pza', 200.000, 100.00, 20000.00),
(7, 7, 6, 500.000, 'pza', 500.000, 52.00, 26000.00),
(8, 8, 7, 23.000, 'g', 23.000, 34.00, 782.00),
(9, 9, 7, 123.000, 'g', 123.000, 233.00, 28659.00),
(10, 10, 8, 123.000, 'ml', 123.000, 40.00, 4920.00),
(11, 11, 8, 500.000, 'ml', 500.000, 40.00, 20000.00),
(12, 12, 8, 4999.999, 'ml', 4999.999, 25.00, 124999.98),
(13, 13, 2, 5000.000, 'ml', 5000.000, 10.00, 50000.00),
(14, 14, 1, 12.000, 'kg', 12000.000, 23.00, 276.00),
(15, 15, 3, 111.000, 'pza', 111.000, 120.00, 13320.00),
(16, 16, 9, 1234.000, 'pza', 1234.000, 12.00, 14808.00),
(17, 17, 12, 500.000, 'ml', 500.000, 10.00, 5000.00),
(18, 18, 11, 100.000, 'ml', 100.000, 1.00, 100.00),
(19, 18, 14, 100.000, 'ml', 100.000, 1.00, 100.00),
(20, 18, 13, 110.000, 'ml', 110.000, 1.00, 110.00),
(21, 18, 10, 111.000, 'ml', 111.000, 1.00, 111.00),
(22, 19, 11, 111.000, 'ml', 111.000, 1.00, 111.00),
(23, 20, 14, 111.000, 'ml', 111.000, 1.00, 111.00),
(24, 22, 25, 500.000, 'g', 500.000, 1.20, 600.00),
(25, 26, 34, 50.000, 'pza', 50.000, 8.00, 400.00),
(26, 26, 38, 30.000, 'pza', 30.000, 8.00, 240.00),
(27, 26, 31, 50.000, 'pza', 50.000, 12.00, 600.00),
(28, 26, 37, 30.000, 'pza', 30.000, 45.00, 1350.00),
(29, 26, 36, 30.000, 'pza', 30.000, 18.00, 540.00),
(30, 21, 15, 5.000, 'kg', 5000.000, 139.80, 699.00),
(31, 21, 16, 10.000, 'kg', 10000.000, 149.00, 1490.00),
(32, 26, 33, 50.000, 'pza', 50.000, 2.00, 100.00),
(33, 22, 22, 100.000, 'pza', 100.000, 1.00, 100.00),
(34, 22, 23, 100.000, 'pza', 100.000, 0.50, 50.00),
(35, 22, 18, 0.250, 'L', 250.000, 824.00, 206.00),
(36, 22, 19, 200.000, 'ml', 200.000, 5.00, 1000.00),
(37, 25, 30, 300.000, 'pza', 300.000, 2.50, 750.00),
(38, 22, 26, 100.000, 'g', 100.000, 12.00, 1200.00),
(39, 22, 24, 1000.000, 'g', 1000.000, 1.10, 1100.00),
(40, 26, 39, 30.000, 'pza', 30.000, 5.00, 150.00),
(41, 21, 17, 5.000, 'kg', 5000.000, 179.00, 895.00),
(42, 23, 20, 300.000, 'pza', 300.000, 0.50, 150.00),
(43, 23, 21, 100.000, 'pza', 100.000, 1.50, 150.00),
(44, 23, 29, 30.000, 'pza', 30.000, 30.00, 900.00),
(45, 26, 32, 50.000, 'pza', 50.000, 4.00, 200.00),
(46, 26, 35, 50.000, 'pza', 50.000, 2.00, 100.00),
(47, 24, 27, 24.000, 'pza', 24.000, 25.00, 600.00),
(48, 24, 28, 48.000, 'pza', 48.000, 16.63, 798.24),
(55, 28, 19, 100.000, 'ml', 100.000, 3.00, 300.00),
(56, 29, 40, 20.000, 'kg', 20000.000, 30.00, 600.00),
(57, 30, 14, 400.000, 'ml', 400.000, 10.00, 4000.00),
(58, 31, 28, 2.000, 'pza', 2.000, 23.00, 46.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `costos_produccion`
--

CREATE TABLE `costos_produccion` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `costo_materiales` decimal(10,2) NOT NULL DEFAULT 0.00,
  `costo_empaque` decimal(10,2) NOT NULL DEFAULT 0.00,
  `mano_obra` decimal(10,2) NOT NULL DEFAULT 20.00,
  `gastos_indirectos` decimal(10,2) NOT NULL DEFAULT 10.00,
  `precio_venta` decimal(10,2) NOT NULL DEFAULT 0.00,
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `costos_produccion`
--

INSERT INTO `costos_produccion` (`id`, `producto_id`, `costo_materiales`, `costo_empaque`, `mano_obra`, `gastos_indirectos`, `precio_venta`, `fecha_actualizacion`) VALUES
(1, 1, 75.00, 12.00, 20.00, 10.00, 229.00, '2026-11-19 07:48:15'),
(2, 2, 75.00, 12.00, 20.00, 10.00, 229.00, '2026-11-19 07:48:15'),
(3, 3, 73.00, 12.00, 20.00, 10.00, 219.00, '2026-11-19 07:48:15'),
(4, 4, 80.00, 12.00, 20.00, 10.00, 249.00, '2026-11-19 07:48:15'),
(5, 5, 77.00, 12.00, 20.00, 10.00, 239.00, '2026-11-19 07:48:15'),
(6, 10, 22.47, 23.00, 20.00, 16.70, 179.00, '2026-11-24 17:30:12'),
(7, 11, 16.18, 15.00, 10.00, 5.77, 99.00, '2026-11-24 17:30:12'),
(8, 12, 87.40, 23.00, 20.00, 8.00, 279.00, '2026-11-24 17:30:12'),
(9, 13, 150.51, 58.00, 15.00, 5.00, 399.00, '2026-11-24 17:45:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empaquetados`
--

CREATE TABLE `empaquetados` (
  `id` int(11) NOT NULL,
  `orden_id` int(11) NOT NULL,
  `cantidad_empaquetada` int(11) NOT NULL,
  `tiempo_empaque_minutos` int(11) DEFAULT 20,
  `costo_empaque_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `liberado_a_inventario` tinyint(1) DEFAULT 0,
  `fecha_empaque` datetime DEFAULT current_timestamp(),
  `responsable_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `empaquetados`
--

INSERT INTO `empaquetados` (`id`, `orden_id`, `cantidad_empaquetada`, `tiempo_empaque_minutos`, `costo_empaque_total`, `liberado_a_inventario`, `fecha_empaque`, `responsable_id`) VALUES
(1, 1, 9, 20, 108.00, 1, '2026-11-19 07:48:15', 2),
(2, 2, 10, 12, 10.00, 1, '2026-11-19 11:03:25', 1),
(3, 5, 23, 25, 20.00, 1, '2026-11-19 20:43:12', 1),
(4, 6, 2, 12, 12.00, 1, '2026-11-21 08:42:30', 1),
(5, 7, 20, 12, 100.00, 1, '2026-11-21 08:48:06', 1),
(6, 8, 22, 12, 9.99, 1, '2026-11-22 15:44:32', 1),
(7, 9, 11, 11, 220.98, 1, '2026-11-22 16:08:07', 1),
(8, 10, 12, 12, 123.00, 1, '2026-11-23 12:48:30', 1),
(9, 11, 10, 20, 230.00, 1, '2026-11-24 17:57:37', 1),
(10, 12, 10, 20, 150.00, 1, '2026-11-24 17:57:37', 1),
(11, 13, 10, 20, 580.00, 1, '2026-11-24 17:57:37', 1),
(12, 15, 29, 13, 123.00, 1, '2026-11-24 19:43:03', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envios`
--

CREATE TABLE `envios` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `paqueteria` varchar(100) NOT NULL,
  `numero_guia` varchar(100) NOT NULL,
  `estado` enum('Generado','En tránsito','Entregado') DEFAULT 'Generado',
  `fecha_envio` datetime DEFAULT current_timestamp(),
  `fecha_entrega` datetime DEFAULT NULL,
  `despachado_por_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `envios`
--

INSERT INTO `envios` (`id`, `pedido_id`, `paqueteria`, `numero_guia`, `estado`, `fecha_envio`, `fecha_entrega`, `despachado_por_id`) VALUES
(1, 1, 'Estafeta', 'EST-789456123MX', 'Entregado', '2026-11-06 09:30:00', '2026-11-08 15:00:00', 3),
(2, 2, 'DHL Express', 'DHL-5544332211', 'En tránsito', '2026-11-13 11:00:00', NULL, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gastos_operativos`
--

CREATE TABLE `gastos_operativos` (
  `id` int(11) NOT NULL,
  `rubro` varchar(100) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha_gasto` date NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `gastos_operativos`
--

INSERT INTO `gastos_operativos` (`id`, `rubro`, `monto`, `fecha_gasto`, `descripcion`, `usuario_id`, `fecha_registro`) VALUES
(1, 'Facebook e Instagram Ads', 450.00, '2026-11-05', 'Campaña de lanzamiento colección invierno', 1, '2026-11-19 07:48:15'),
(2, 'Fotografía y diseño', 600.00, '2026-11-01', 'Sesión fotográfica de producto y retoque', 1, '2026-11-19 07:48:15'),
(3, 'Muestras y obsequios', 150.00, '2026-11-08', 'Velas mini para influencers locales', 1, '2026-11-19 07:48:15'),
(4, 'Impresos y tarjetas de agradecimiento', 200.00, '2026-11-04', 'Tarjetas caligrafiadas para pedidos', 1, '2026-11-19 07:48:15'),
(5, 'Mantenimiento', 152.00, '2026-11-19', 'sds', 1, '2026-11-19 11:29:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inspecciones_calidad`
--

CREATE TABLE `inspecciones_calidad` (
  `id` int(11) NOT NULL,
  `orden_id` int(11) NOT NULL,
  `aspecto_visual` tinyint(1) DEFAULT 1,
  `seguridad_envase` tinyint(1) DEFAULT 1,
  `combustion_correcta` tinyint(1) DEFAULT 1,
  `cantidad_aprobada` int(11) NOT NULL,
  `cantidad_rechazada` int(11) NOT NULL DEFAULT 0,
  `motivo_rechazo` text DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `inspector_id` int(11) NOT NULL,
  `fecha_inspeccion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inspecciones_calidad`
--

INSERT INTO `inspecciones_calidad` (`id`, `orden_id`, `aspecto_visual`, `seguridad_envase`, `combustion_correcta`, `cantidad_aprobada`, `cantidad_rechazada`, `motivo_rechazo`, `observaciones`, `inspector_id`, `fecha_inspeccion`) VALUES
(1, 1, 1, 1, 1, 9, 1, 'Leve rechupe y burbuja en superficie', NULL, 2, '2026-11-19 07:48:15'),
(2, 2, 1, 1, 1, 10, 0, NULL, NULL, 1, '2026-11-19 11:03:08'),
(3, 5, 1, 1, 1, 23, 0, NULL, NULL, 1, '2026-11-19 20:42:59'),
(4, 6, 1, 1, 1, 2, 0, NULL, NULL, 1, '2026-11-21 08:42:15'),
(5, 7, 1, 1, 1, 20, 0, NULL, NULL, 1, '2026-11-21 08:47:51'),
(6, 8, 1, 1, 1, 22, 0, NULL, NULL, 1, '2026-11-22 15:44:23'),
(7, 9, 1, 1, 1, 11, 0, NULL, '', 1, '2026-11-22 16:07:58'),
(8, 10, 1, 1, 1, 12, 0, NULL, '', 1, '2026-11-23 12:48:23'),
(9, 11, 1, 1, 1, 10, 0, NULL, 'SIMULACION: aprobacion ficticia, no prueba real', 1, '2026-11-24 17:45:24'),
(10, 12, 1, 1, 1, 10, 0, NULL, 'SIMULACION: combustion no aplica; valor 1 por compatibilidad con interfaz', 1, '2026-11-24 17:45:24'),
(11, 13, 1, 1, 1, 10, 0, NULL, 'SIMULACION: combustion no aplica; valor 1 por compatibilidad con interfaz', 1, '2026-11-24 17:45:24'),
(12, 15, 1, 1, 1, 29, 0, NULL, '', 1, '2026-11-24 19:42:46');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_terminado`
--

CREATE TABLE `inventario_terminado` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad_fisica` int(11) NOT NULL DEFAULT 0,
  `cantidad_reservada` int(11) NOT NULL DEFAULT 0,
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Volcado de datos para la tabla `inventario_terminado`
--

INSERT INTO `inventario_terminado` (`id`, `producto_id`, `cantidad_fisica`, `cantidad_reservada`, `fecha_actualizacion`) VALUES
(1, 1, 27, 1, '2026-11-21 21:56:18'),
(2, 2, 1, 1, '2026-11-26 17:09:08'),
(3, 3, 16, 0, '2026-11-24 17:59:46'),
(4, 4, 2, 0, '2026-11-21 21:56:18'),
(5, 5, 6, 3, '2026-11-24 19:16:56'),
(6, 7, 34, 0, '2026-11-22 16:08:07'),
(7, 8, 22, 0, '2026-11-22 15:44:32'),
(8, 9, 12, 0, '2026-11-23 12:48:30'),
(9, 10, 10, 0, '2026-11-24 17:45:24'),
(10, 11, 10, 0, '2026-11-24 17:45:24'),
(11, 13, 10, 0, '2026-11-24 17:45:24'),
(12, 14, 4, 0, '2026-11-24 19:47:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inversiones_capital`
--

CREATE TABLE `inversiones_capital` (
  `id` int(11) NOT NULL,
  `concepto` varchar(150) NOT NULL,
  `monto` decimal(12,2) NOT NULL,
  `fecha` date NOT NULL,
  `notas` text DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inversiones_capital`
--

INSERT INTO `inversiones_capital` (`id`, `concepto`, `monto`, `fecha`, `notas`, `fecha_registro`) VALUES
(1, 'Presupuesto inicial de lanzamiento', 3500.00, '2026-10-15', 'Fondo de arranque taller y primeras compras de material', '2026-11-19 07:48:15'),
(2, 'Equipamiento de taller y fundidora', 4500.00, '2026-10-20', 'Termómetros digitales, jarras de vertido y balanza', '2026-11-19 07:48:15'),
(3, 'fd', 23.00, '2026-11-22', 'Categoría: Maquinaria y equipo', '2026-11-22 15:56:45'),
(4, 'Molde escultórico Nube de Vainilla', 970.00, '2026-11-24', 'Molde reutilizable. Vida útil estimada de 100 usos. Amortización por unidad de $9.70.', '2026-11-24 17:30:26'),
(5, 'Molde Jardín Cítrico Wax Melts', 177.00, '2026-11-24', 'Molde reutilizable. Vida útil estimada de 100 usos. Amortización por unidad de $1.77.', '2026-11-24 17:30:26');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materiales`
--

CREATE TABLE `materiales` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `categoria` enum('Cera','Esencia','Mecha','Recipiente','Empaque','Etiqueta','Otro') NOT NULL,
  `unidad_medida` enum('g','kg','ml','L','pza') NOT NULL,
  `unidad_base` enum('g','ml','pza') NOT NULL,
  `factor_a_base` decimal(10,4) NOT NULL DEFAULT 1.0000,
  `existencia` decimal(12,3) NOT NULL DEFAULT 0.000,
  `stock_minimo` decimal(12,3) NOT NULL DEFAULT 0.000,
  `costo_unitario_promedio` decimal(10,4) NOT NULL DEFAULT 0.0000,
  `estado` enum('Disponible','Bajo','Agotado') NOT NULL DEFAULT 'Agotado',
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Volcado de datos para la tabla `materiales`
--

INSERT INTO `materiales` (`id`, `nombre`, `categoria`, `unidad_medida`, `unidad_base`, `factor_a_base`, `existencia`, `stock_minimo`, `costo_unitario_promedio`, `estado`, `fecha_actualizacion`) VALUES
(1, 'Cera de soya', 'Cera', 'kg', 'g', 1000.0000, 16856.000, 4000.000, 0.1490, 'Disponible', '2026-11-24 17:16:08'),
(2, 'Esencias aromáticas', 'Esencia', 'ml', 'ml', 1.0000, 920.000, 300.000, 0.8240, 'Disponible', '2026-11-24 17:16:08'),
(3, 'Mechas de algodón', 'Mecha', 'pza', 'pza', 1.0000, 129.000, 50.000, 1.4990, 'Disponible', '2026-11-24 19:37:08'),
(4, 'Recipientes de vidrio 200g', 'Recipiente', 'pza', 'pza', 1.0000, 74.000, 20.000, 24.9917, 'Disponible', '2026-11-24 17:16:08'),
(5, 'Etiquetas LUMÉ', 'Etiqueta', 'pza', 'pza', 1.0000, 260.000, 30.000, 3.5000, 'Disponible', '2026-11-23 23:17:24'),
(6, 'Cajas de empaque', 'Empaque', 'pza', 'pza', 1.0000, 266.000, 20.000, 12.0000, 'Disponible', '2026-11-23 23:17:24'),
(7, 'sds', 'Esencia', 'kg', 'g', 1000.0000, 146.000, 25.000, 201.6507, 'Disponible', '2026-11-19 09:44:27'),
(8, 'aaaa', 'Esencia', 'ml', 'ml', 1.0000, 5573.083, 234.000, 26.6619, 'Disponible', '2026-11-21 08:41:40'),
(9, 'yhth', 'Mecha', 'pza', 'pza', 1.0000, 1234.000, 222.000, 12.0000, 'Disponible', '2026-11-23 12:44:31'),
(10, 'Esencia de vainilla y ámbar', 'Esencia', 'ml', 'ml', 1.0000, 111.000, 100.000, 0.8240, 'Disponible', '2026-11-24 17:16:24'),
(11, 'Esencia de lavanda', 'Esencia', 'ml', 'ml', 1.0000, 211.000, 100.000, 0.8240, 'Disponible', '2026-11-24 17:16:24'),
(12, 'Esencia de cítricos y bergamota', 'Esencia', 'ml', 'ml', 1.0000, 500.000, 100.000, 0.8240, 'Disponible', '2026-11-24 17:16:24'),
(13, 'Esencia de sándalo y cedro', 'Esencia', 'ml', 'ml', 1.0000, 110.000, 100.000, 0.8240, 'Disponible', '2026-11-24 17:16:24'),
(14, 'Esencia de rosa y peonía', 'Esencia', 'ml', 'ml', 1.0000, 131.000, 100.000, 6.8312, 'Disponible', '2026-11-24 19:37:08'),
(15, 'Cera APF', 'Cera', 'g', 'g', 1.0000, 3500.000, 1000.000, 0.1398, 'Disponible', '2026-11-24 17:45:24'),
(16, 'Cera BPF', 'Cera', 'g', 'g', 1.0000, 7500.000, 1000.000, 0.1490, 'Disponible', '2026-11-24 17:45:24'),
(17, 'Mezcla APF/estearina', 'Cera', 'g', 'g', 1.0000, 4400.000, 1000.000, 0.1790, 'Disponible', '2026-11-24 17:45:24'),
(18, 'Esencia concentrada citrica', 'Esencia', 'ml', 'ml', 1.0000, 190.000, 100.000, 0.8240, 'Disponible', '2026-11-24 17:45:24'),
(19, 'Esencia premium DIY', 'Esencia', 'ml', 'ml', 1.0000, 200.000, 100.000, 4.0000, 'Disponible', '2026-11-24 18:11:24'),
(20, 'Pabilo cortado de 20 cm', 'Mecha', 'pza', 'pza', 1.0000, 290.000, 20.000, 0.5000, 'Disponible', '2026-11-24 17:45:24'),
(21, 'Pabilo de algodon individual', 'Mecha', 'pza', 'pza', 1.0000, 100.000, 20.000, 1.5000, 'Disponible', '2026-11-24 17:45:24'),
(22, 'Colorante escultorico porcion', 'Otro', 'pza', 'pza', 1.0000, 90.000, 20.000, 1.0000, 'Disponible', '2026-11-24 17:45:24'),
(23, 'Colorante melts porcion', 'Otro', 'pza', 'pza', 1.0000, 90.000, 20.000, 0.5000, 'Disponible', '2026-11-24 17:45:24'),
(24, 'Manteca cosmetica', 'Otro', 'g', 'g', 1.0000, 1000.000, 100.000, 1.1000, 'Disponible', '2026-11-24 17:45:24'),
(25, 'Aceite cosmetico', 'Otro', 'g', 'g', 1.0000, 500.000, 100.000, 1.2000, 'Disponible', '2026-11-24 17:45:24'),
(26, 'Fragancia dermica', 'Esencia', 'g', 'g', 1.0000, 100.000, 20.000, 12.0000, 'Disponible', '2026-11-24 17:45:24'),
(27, 'Recipiente para vela de masaje', 'Recipiente', 'pza', 'pza', 1.0000, 24.000, 10.000, 25.0000, 'Disponible', '2026-11-24 17:45:24'),
(28, 'Vaso Monaco 140 ml', 'Recipiente', 'pza', 'pza', 1.0000, 0.000, 24.000, 17.0547, 'Agotado', '2026-11-24 19:37:08'),
(29, 'Pabilos y centradores kit', 'Mecha', 'pza', 'pza', 1.0000, 20.000, 10.000, 30.0000, 'Disponible', '2026-11-24 17:45:24'),
(30, 'Etiquetas LUME nuevas presentaciones', 'Etiqueta', 'pza', 'pza', 1.0000, 260.000, 50.000, 2.5000, 'Disponible', '2026-11-24 17:45:24'),
(31, 'Caja kraft escultorica', 'Empaque', 'pza', 'pza', 1.0000, 40.000, 20.000, 12.0000, 'Disponible', '2026-11-24 17:45:24'),
(32, 'Proteccion escultorica porcion', 'Empaque', 'pza', 'pza', 1.0000, 40.000, 20.000, 4.0000, 'Disponible', '2026-11-24 17:45:24'),
(33, 'Cinta y sello juego', 'Empaque', 'pza', 'pza', 1.0000, 40.000, 20.000, 2.0000, 'Disponible', '2026-11-24 17:45:24'),
(34, 'Blister wax melts', 'Empaque', 'pza', 'pza', 1.0000, 40.000, 20.000, 8.0000, 'Disponible', '2026-11-24 17:45:24'),
(35, 'Proteccion y sello melts', 'Empaque', 'pza', 'pza', 1.0000, 40.000, 20.000, 2.0000, 'Disponible', '2026-11-24 17:45:24'),
(36, 'Caja y proteccion masaje', 'Empaque', 'pza', 'pza', 1.0000, 30.000, 10.000, 18.0000, 'Disponible', '2026-11-24 17:45:24'),
(37, 'Caja kraft y relleno DIY', 'Empaque', 'pza', 'pza', 1.0000, 20.000, 10.000, 45.0000, 'Disponible', '2026-11-24 17:45:24'),
(38, 'Bolsas y dosificador DIY', 'Empaque', 'pza', 'pza', 1.0000, 20.000, 10.000, 8.0000, 'Disponible', '2026-11-24 17:45:24'),
(39, 'Manual y etiquetas DIY', 'Empaque', 'pza', 'pza', 1.0000, 20.000, 10.000, 5.0000, 'Disponible', '2026-11-24 17:45:24'),
(40, 'Cera de abeja', 'Cera', 'kg', 'g', 1000.0000, 14000.000, 20.000, 0.0300, 'Disponible', '2026-11-24 19:37:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_inventario_terminado`
--

CREATE TABLE `movimientos_inventario_terminado` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `tipo_movimiento` enum('Entrada por producción','Reserva por pedido','Liberación de reserva','Salida por despacho','Devolución','Ajuste manual') NOT NULL,
  `cantidad` int(11) NOT NULL,
  `cantidad_fisica_posterior` int(11) NOT NULL,
  `cantidad_reservada_posterior` int(11) NOT NULL,
  `referencia_id` int(11) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `movimientos_inventario_terminado`
--

INSERT INTO `movimientos_inventario_terminado` (`id`, `producto_id`, `tipo_movimiento`, `cantidad`, `cantidad_fisica_posterior`, `cantidad_reservada_posterior`, `referencia_id`, `motivo`, `usuario_id`, `fecha`) VALUES
(1, 1, 'Entrada por producción', 10, 30, 2, 2, 'Liberación de calidad y empaquetado', 1, '2026-11-19 11:03:25'),
(2, 2, 'Reserva por pedido', 1, 13, 2, 5, 'Reserva de inventario por pedido', 11, '2026-11-19 19:23:25'),
(3, 2, 'Salida por despacho', 1, 12, 1, 5, 'Movimiento simulado del pedido LUM-3369692D75E34D0E91DC', 10, '2026-11-19 20:22:25'),
(4, 1, 'Salida por despacho', 1, 29, 1, 3, 'Movimiento simulado del pedido #0003', 10, '2026-11-19 20:30:27'),
(5, 2, 'Salida por despacho', 1, 11, 0, 3, 'Movimiento simulado del pedido #0003', 10, '2026-11-19 20:30:27'),
(6, 1, 'Reserva por pedido', 1, 29, 2, 6, 'Reserva de inventario por pedido', 12, '2026-11-19 20:31:20'),
(7, 2, 'Reserva por pedido', 1, 11, 1, 6, 'Reserva de inventario por pedido', 12, '2026-11-19 20:31:20'),
(8, 4, 'Reserva por pedido', 2, 6, 2, 6, 'Reserva de inventario por pedido', 12, '2026-11-19 20:31:20'),
(9, 5, 'Reserva por pedido', 4, 10, 5, 6, 'Reserva de inventario por pedido', 12, '2026-11-19 20:31:20'),
(10, 1, 'Salida por despacho', 1, 28, 1, 6, 'Movimiento simulado del pedido LUM-D0A518EBD7E34D5D80C7', 10, '2026-11-19 20:32:15'),
(11, 2, 'Salida por despacho', 1, 10, 0, 6, 'Movimiento simulado del pedido LUM-D0A518EBD7E34D5D80C7', 10, '2026-11-19 20:32:15'),
(12, 4, 'Salida por despacho', 2, 4, 0, 6, 'Movimiento simulado del pedido LUM-D0A518EBD7E34D5D80C7', 10, '2026-11-19 20:32:15'),
(13, 5, 'Salida por despacho', 4, 6, 1, 6, 'Movimiento simulado del pedido LUM-D0A518EBD7E34D5D80C7', 10, '2026-11-19 20:32:15'),
(14, 7, 'Entrada por producción', 23, 23, 0, 5, 'Liberación de calidad y empaquetado', 1, '2026-11-19 20:43:12'),
(15, 5, 'Entrada por producción', 2, 8, 1, 6, 'Liberación de calidad y empaquetado', 1, '2026-11-21 08:42:30'),
(16, 3, 'Entrada por producción', 20, 20, 0, 7, 'Liberación de calidad y empaquetado', 1, '2026-11-21 08:48:06'),
(17, 5, 'Reserva por pedido', 1, 8, 2, 7, 'Reserva de inventario por pedido', 11, '2026-11-21 09:06:59'),
(18, 5, 'Salida por despacho', 1, 7, 1, 7, 'Movimiento simulado del pedido LUM-D4B7695DE4DB48AEB221', 10, '2026-11-21 09:07:39'),
(19, 2, 'Reserva por pedido', 1, 10, 1, 8, 'Reserva de inventario por pedido', 11, '2026-11-21 09:21:58'),
(20, 5, 'Reserva por pedido', 1, 7, 2, 8, 'Reserva de inventario por pedido', 11, '2026-11-21 09:21:58'),
(21, 2, 'Reserva por pedido', 1, 10, 2, 9, 'Reserva de inventario por pedido', 13, '2026-11-21 11:43:01'),
(22, 4, 'Reserva por pedido', 1, 4, 1, 9, 'Reserva de inventario por pedido', 13, '2026-11-21 11:43:01'),
(23, 5, 'Reserva por pedido', 1, 7, 3, 9, 'Reserva de inventario por pedido', 13, '2026-11-21 11:43:01'),
(24, 2, 'Salida por despacho', 1, 9, 1, 9, 'Movimiento simulado del pedido LUM-E803D88AFE14443FA681', 10, '2026-11-21 11:46:45'),
(25, 4, 'Salida por despacho', 1, 3, 0, 9, 'Movimiento simulado del pedido LUM-E803D88AFE14443FA681', 10, '2026-11-21 11:46:45'),
(26, 5, 'Salida por despacho', 1, 6, 2, 9, 'Movimiento simulado del pedido LUM-E803D88AFE14443FA681', 10, '2026-11-21 11:46:45'),
(27, 2, 'Reserva por pedido', 1, 9, 2, 10, 'Reserva de inventario por pedido', 11, '2026-11-21 21:31:46'),
(28, 1, 'Reserva por pedido', 1, 28, 2, 11, 'Reserva de inventario por pedido', 12, '2026-11-21 21:38:01'),
(29, 2, 'Reserva por pedido', 1, 9, 3, 11, 'Reserva de inventario por pedido', 12, '2026-11-21 21:38:01'),
(30, 3, 'Reserva por pedido', 1, 20, 1, 11, 'Reserva de inventario por pedido', 12, '2026-11-21 21:38:01'),
(31, 4, 'Reserva por pedido', 1, 3, 1, 11, 'Reserva de inventario por pedido', 12, '2026-11-21 21:38:01'),
(32, 2, 'Reserva por pedido', 1, 9, 4, 12, 'Reserva de inventario por pedido', 12, '2026-11-21 21:51:10'),
(33, 2, 'Salida por despacho', 1, 8, 3, 10, 'Movimiento del pedido LUM-5728B0BB88384EA7AF07', 10, '2026-11-21 21:56:12'),
(34, 1, 'Salida por despacho', 1, 27, 1, 11, 'Movimiento del pedido LUM-3E93C1CDFBC140F786DC', 10, '2026-11-21 21:56:18'),
(35, 2, 'Salida por despacho', 1, 7, 2, 11, 'Movimiento del pedido LUM-3E93C1CDFBC140F786DC', 10, '2026-11-21 21:56:18'),
(36, 3, 'Salida por despacho', 1, 19, 0, 11, 'Movimiento del pedido LUM-3E93C1CDFBC140F786DC', 10, '2026-11-21 21:56:18'),
(37, 4, 'Salida por despacho', 1, 2, 0, 11, 'Movimiento del pedido LUM-3E93C1CDFBC140F786DC', 10, '2026-11-21 21:56:18'),
(38, 2, 'Salida por despacho', 1, 6, 1, 12, 'Movimiento del pedido LUM-6B94E4C3AA8D4CA29F6E', 10, '2026-11-21 21:56:27'),
(39, 2, 'Liberación de reserva', 1, 6, 0, 8, 'Movimiento del pedido LUM-69F48D883D654047BC6F', 10, '2026-11-21 21:56:44'),
(40, 5, 'Liberación de reserva', 1, 6, 1, 8, 'Movimiento del pedido LUM-69F48D883D654047BC6F', 10, '2026-11-21 21:56:44'),
(41, 2, 'Reserva por pedido', 1, 6, 1, 13, 'Reserva de inventario por pedido', 12, '2026-11-21 22:07:09'),
(42, 3, 'Reserva por pedido', 1, 19, 1, 14, 'Reserva de inventario por pedido', 12, '2026-11-21 22:09:34'),
(43, 3, 'Salida por despacho', 1, 18, 0, 14, 'Movimiento del pedido LUM-D8B045B9BC97473192D6', 10, '2026-11-21 23:02:22'),
(44, 2, 'Salida por despacho', 1, 5, 0, 13, 'Movimiento del pedido LUM-1E7958EAFED74FB98382', 10, '2026-11-22 14:58:02'),
(45, 8, 'Entrada por producción', 22, 22, 0, 8, 'Liberación de calidad y empaquetado', 1, '2026-11-22 15:44:32'),
(46, 7, 'Entrada por producción', 11, 34, 0, 9, 'Liberación de calidad y empaquetado', 1, '2026-11-22 16:08:07'),
(47, 2, 'Reserva por pedido', 1, 5, 1, 15, 'Reserva de inventario por pedido', 15, '2026-11-23 12:41:31'),
(48, 3, 'Reserva por pedido', 1, 18, 1, 15, 'Reserva de inventario por pedido', 15, '2026-11-23 12:41:31'),
(49, 9, 'Entrada por producción', 12, 12, 0, 10, 'Liberación de calidad y empaquetado', 1, '2026-11-23 12:48:30'),
(50, 2, 'Salida por despacho', 1, 4, 0, 15, 'Movimiento del pedido LUM-64D6D923AFFC481D8516', 10, '2026-11-23 12:49:55'),
(51, 3, 'Salida por despacho', 1, 17, 0, 15, 'Movimiento del pedido LUM-64D6D923AFFC481D8516', 10, '2026-11-23 12:49:55'),
(52, 3, 'Reserva por pedido', 1, 17, 1, 16, 'Reserva de inventario por pedido', 12, '2026-11-23 19:22:04'),
(53, 10, 'Entrada por producción', 10, 10, 0, 11, 'SIMULACION: entrada de lote terminado', 1, '2026-11-24 17:45:24'),
(54, 11, 'Entrada por producción', 10, 10, 0, 12, 'SIMULACION: entrada de lote terminado', 1, '2026-11-24 17:45:24'),
(55, 13, 'Entrada por producción', 10, 10, 0, 13, 'SIMULACION: entrada de lote terminado', 1, '2026-11-24 17:45:24'),
(56, 3, 'Salida por despacho', 1, 16, 0, 16, 'Movimiento del pedido LUM-A53DEB263707479D80C1', 10, '2026-11-24 17:59:46'),
(57, 5, 'Reserva por pedido', 1, 6, 2, 17, 'Reserva de inventario por pedido', 18, '2026-11-24 18:06:17'),
(58, 5, 'Reserva por pedido', 1, 6, 3, 18, 'Reserva de inventario por pedido', 12, '2026-11-24 19:16:56'),
(59, 14, 'Entrada por producción', 29, 29, 0, 15, 'Liberación de calidad y empaquetado', 1, '2026-11-24 19:43:03'),
(60, 14, 'Reserva por pedido', 25, 29, 25, 19, 'Reserva de inventario por pedido', 12, '2026-11-24 19:45:25'),
(61, 14, 'Salida por despacho', 25, 4, 0, 19, 'Movimiento del pedido LUM-EE3EB0CB0DCE4F60B3FB', 10, '2026-11-24 19:47:42'),
(62, 2, 'Reserva por pedido', 1, 4, 1, 20, 'Reserva de inventario por pedido', 11, '2026-11-26 16:20:58'),
(63, 2, 'Reserva por pedido', 3, 4, 4, 21, 'Reserva de inventario por pedido', 11, '2026-11-26 16:35:21'),
(64, 2, 'Salida por despacho', 3, 1, 1, 21, 'Movimiento del pedido LUM-B8147EB6C7094535A2EA', 10, '2026-11-26 17:09:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_materiales`
--

CREATE TABLE `movimientos_materiales` (
  `id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `tipo_movimiento` enum('Entrada por compra','Consumo por producción','Consumo por empaque','Ajuste manual','Merma o daño') NOT NULL,
  `cantidad` decimal(12,3) NOT NULL,
  `existencia_anterior` decimal(12,3) NOT NULL,
  `existencia_posterior` decimal(12,3) NOT NULL,
  `referencia_id` int(11) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `movimientos_materiales`
--

INSERT INTO `movimientos_materiales` (`id`, `material_id`, `tipo_movimiento`, `cantidad`, `existencia_anterior`, `existencia_posterior`, `referencia_id`, `motivo`, `usuario_id`, `fecha`) VALUES
(1, 1, 'Entrada por compra', 2000.000, 3000.000, 5000.000, 4, 'Recepción de compra 5', 1, '2026-11-19 09:14:06'),
(2, 5, 'Entrada por compra', 200.000, 60.000, 260.000, 5, 'Recepción de compra 6', 1, '2026-11-19 09:32:29'),
(3, 6, 'Entrada por compra', 500.000, 8.000, 508.000, 6, 'Recepción de compra 7', 1, '2026-11-19 09:36:26'),
(4, 7, 'Entrada por compra', 23.000, 0.000, 23.000, 7, 'Recepción de compra 8', 1, '2026-11-19 09:43:45'),
(5, 7, 'Entrada por compra', 123.000, 23.000, 146.000, 8, 'Recepción de compra 9', 1, '2026-11-19 09:44:27'),
(6, 8, 'Entrada por compra', 123.000, 0.000, 123.000, 9, 'Recepción de compra 10', 1, '2026-11-19 09:49:05'),
(7, 8, 'Entrada por compra', 500.000, 123.000, 623.000, 10, 'Recepción de compra 11', 1, '2026-11-19 09:49:55'),
(8, 4, 'Entrada por compra', 50.000, 36.000, 86.000, 11, 'Recepción de compra 4', 1, '2026-11-19 17:03:07'),
(9, 8, 'Entrada por compra', 4999.999, 623.000, 5622.999, 12, 'Recepción de compra 12', 1, '2026-11-19 20:35:34'),
(10, 3, 'Consumo por producción', 46.000, 120.000, 74.000, 5, 'Consumo para orden de producción', 1, '2026-11-19 20:42:29'),
(11, 3, 'Consumo por producción', 4.000, 74.000, 70.000, 6, 'Consumo para orden de producción', 1, '2026-11-21 08:41:40'),
(12, 8, 'Consumo por producción', 49.916, 5622.999, 5573.083, 6, 'Consumo para orden de producción', 1, '2026-11-21 08:41:40'),
(13, 2, 'Entrada por compra', 5000.000, 420.000, 5420.000, 13, 'Recepción de compra 13', 1, '2026-11-21 08:46:53'),
(14, 2, 'Consumo por producción', 3000.000, 5420.000, 2420.000, 7, 'Consumo para orden de producción', 1, '2026-11-21 08:47:14'),
(15, 1, 'Entrada por compra', 12000.000, 5000.000, 17000.000, 14, 'Recepción de compra 14', 1, '2026-11-22 15:17:07'),
(16, 6, 'Consumo por producción', 242.000, 508.000, 266.000, 8, 'Consumo para orden de producción', 1, '2026-11-22 15:43:27'),
(17, 2, 'Consumo por producción', 1500.000, 2420.000, 920.000, 4, 'Consumo para orden de producción', 2, '2026-11-22 16:03:35'),
(18, 3, 'Consumo por producción', 22.000, 70.000, 48.000, 9, 'Consumo para orden de producción', 1, '2026-11-22 16:07:37'),
(19, 3, 'Entrada por compra', 111.000, 48.000, 159.000, 15, 'Recepción de compra 15', 1, '2026-11-23 12:43:35'),
(20, 9, 'Entrada por compra', 1234.000, 0.000, 1234.000, 16, 'Recepción de compra 16', 1, '2026-11-23 12:44:31'),
(21, 1, 'Consumo por producción', 144.000, 17000.000, 16856.000, 10, 'Consumo para orden de producción', 1, '2026-11-23 12:47:46'),
(22, 4, 'Consumo por producción', 12.000, 86.000, 74.000, 10, 'Consumo para orden de producción', 1, '2026-11-23 12:47:46'),
(23, 12, 'Entrada por compra', 500.000, 0.000, 500.000, 17, 'Recepción de compra 17', 1, '2026-11-23 23:32:37'),
(24, 10, 'Entrada por compra', 111.000, 0.000, 111.000, 18, 'Recepción de compra 18', 1, '2026-11-23 23:36:50'),
(25, 11, 'Entrada por compra', 100.000, 0.000, 100.000, 18, 'Recepción de compra 18', 1, '2026-11-23 23:36:50'),
(26, 13, 'Entrada por compra', 110.000, 0.000, 110.000, 18, 'Recepción de compra 18', 1, '2026-11-23 23:36:50'),
(27, 14, 'Entrada por compra', 100.000, 0.000, 100.000, 18, 'Recepción de compra 18', 1, '2026-11-23 23:36:50'),
(28, 14, 'Entrada por compra', 111.000, 100.000, 211.000, 19, 'Recepción de compra 20', 1, '2026-11-23 23:37:39'),
(29, 11, 'Entrada por compra', 111.000, 100.000, 211.000, 20, 'Recepción de compra 19', 1, '2026-11-23 23:37:42'),
(30, 15, 'Entrada por compra', 5000.000, 0.000, 5000.000, 21, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(31, 16, 'Entrada por compra', 10000.000, 0.000, 10000.000, 21, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(32, 17, 'Entrada por compra', 5000.000, 0.000, 5000.000, 21, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(33, 25, 'Entrada por compra', 500.000, 0.000, 500.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(34, 22, 'Entrada por compra', 100.000, 0.000, 100.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(35, 23, 'Entrada por compra', 100.000, 0.000, 100.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(36, 18, 'Entrada por compra', 250.000, 0.000, 250.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(37, 19, 'Entrada por compra', 200.000, 0.000, 200.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(38, 26, 'Entrada por compra', 100.000, 0.000, 100.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(39, 24, 'Entrada por compra', 1000.000, 0.000, 1000.000, 22, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(40, 20, 'Entrada por compra', 300.000, 0.000, 300.000, 23, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(41, 21, 'Entrada por compra', 100.000, 0.000, 100.000, 23, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(42, 29, 'Entrada por compra', 30.000, 0.000, 30.000, 23, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(43, 27, 'Entrada por compra', 24.000, 0.000, 24.000, 24, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(44, 28, 'Entrada por compra', 48.000, 0.000, 48.000, 24, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(45, 30, 'Entrada por compra', 300.000, 0.000, 300.000, 25, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(46, 34, 'Entrada por compra', 50.000, 0.000, 50.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(47, 38, 'Entrada por compra', 30.000, 0.000, 30.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(48, 31, 'Entrada por compra', 50.000, 0.000, 50.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(49, 37, 'Entrada por compra', 30.000, 0.000, 30.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(50, 36, 'Entrada por compra', 30.000, 0.000, 30.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(51, 33, 'Entrada por compra', 50.000, 0.000, 50.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(52, 39, 'Entrada por compra', 30.000, 0.000, 30.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(53, 32, 'Entrada por compra', 50.000, 0.000, 50.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(54, 35, 'Entrada por compra', 50.000, 0.000, 50.000, 26, 'SIMULACION: recepcion', 1, '2026-11-24 17:45:24'),
(61, 15, 'Consumo por producción', 1500.000, 5000.000, 3500.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(62, 20, 'Consumo por producción', 10.000, 300.000, 290.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(63, 22, 'Consumo por producción', 10.000, 100.000, 90.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(64, 30, 'Consumo por empaque', 20.000, 300.000, 280.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(65, 31, 'Consumo por empaque', 10.000, 50.000, 40.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(66, 32, 'Consumo por empaque', 10.000, 50.000, 40.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(67, 33, 'Consumo por empaque', 10.000, 50.000, 40.000, 11, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(68, 17, 'Consumo por producción', 600.000, 5000.000, 4400.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(69, 18, 'Consumo por producción', 60.000, 250.000, 190.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(70, 23, 'Consumo por producción', 10.000, 100.000, 90.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(71, 34, 'Consumo por empaque', 10.000, 50.000, 40.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(72, 30, 'Consumo por empaque', 20.000, 280.000, 260.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(73, 35, 'Consumo por empaque', 10.000, 50.000, 40.000, 12, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(75, 16, 'Consumo por producción', 2500.000, 10000.000, 7500.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(76, 19, 'Consumo por producción', 100.000, 200.000, 100.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(77, 28, 'Consumo por producción', 20.000, 48.000, 28.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(78, 29, 'Consumo por producción', 10.000, 30.000, 20.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(79, 37, 'Consumo por empaque', 10.000, 30.000, 20.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(80, 38, 'Consumo por empaque', 10.000, 30.000, 20.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(81, 39, 'Consumo por empaque', 10.000, 30.000, 20.000, 13, 'SIMULACION: consumo de lote', 1, '2026-11-24 17:45:24'),
(82, 19, 'Entrada por compra', 100.000, 100.000, 200.000, 28, 'Recepción de compra 28', 1, '2026-11-24 18:11:24'),
(83, 40, 'Entrada por compra', 20000.000, 0.000, 20000.000, 29, 'Recepción de compra 29', 1, '2026-11-24 19:26:35'),
(84, 14, 'Entrada por compra', 400.000, 211.000, 611.000, 30, 'Recepción de compra 30', 1, '2026-11-24 19:35:58'),
(85, 28, 'Entrada por compra', 2.000, 28.000, 30.000, 31, 'Recepción de compra 31', 1, '2026-11-24 19:37:01'),
(86, 3, 'Consumo por producción', 30.000, 159.000, 129.000, 15, 'Consumo para orden de producción', 1, '2026-11-24 19:37:08'),
(87, 14, 'Consumo por producción', 480.000, 611.000, 131.000, 15, 'Consumo para orden de producción', 1, '2026-11-24 19:37:08'),
(88, 28, 'Consumo por producción', 30.000, 30.000, 0.000, 15, 'Consumo para orden de producción', 1, '2026-11-24 19:37:08'),
(89, 40, 'Consumo por producción', 6000.000, 20000.000, 14000.000, 15, 'Consumo para orden de producción', 1, '2026-11-24 19:37:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_produccion`
--

CREATE TABLE `ordenes_produccion` (
  `id` int(11) NOT NULL,
  `numero_lote` varchar(30) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `receta_id` int(11) NOT NULL,
  `cantidad_planificada` int(11) NOT NULL,
  `cantidad_fabricada` int(11) DEFAULT 0,
  `cantidad_aprobada` int(11) DEFAULT 0,
  `cantidad_rechazada` int(11) DEFAULT 0,
  `cantidad_empaquetada` int(11) DEFAULT 0,
  `etapa` enum('Planeada','En proceso','En curado','Pendiente de calidad','Terminada','Cancelada') DEFAULT 'Planeada',
  `fecha_inicio` datetime DEFAULT current_timestamp(),
  `fecha_fin_curado` date DEFAULT NULL,
  `fecha_terminacion` datetime DEFAULT NULL,
  `responsable_id` int(11) NOT NULL,
  `observaciones` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ordenes_produccion`
--

INSERT INTO `ordenes_produccion` (`id`, `numero_lote`, `producto_id`, `receta_id`, `cantidad_planificada`, `cantidad_fabricada`, `cantidad_aprobada`, `cantidad_rechazada`, `cantidad_empaquetada`, `etapa`, `fecha_inicio`, `fecha_fin_curado`, `fecha_terminacion`, `responsable_id`, `observaciones`) VALUES
(1, 'L-000', 5, 5, 10, 10, 9, 1, 9, 'Terminada', '2026-11-01 09:00:00', '2026-11-08', NULL, 2, 'Lote completado, 1 vela descartada por burbuja en cera'),
(2, 'L-001', 1, 1, 10, 10, 10, 0, 10, 'Terminada', '2026-11-16 10:00:00', '2026-11-12', '2026-11-19 11:03:25', 2, 'Curado día 3 de 7'),
(3, 'L-002', 2, 2, 10, 0, 0, 0, 0, 'En proceso', '2026-11-18 11:30:00', '2026-11-25', NULL, 2, 'Vertido de cera en vasos'),
(4, 'L-003', 3, 3, 10, 0, 0, 0, 0, 'En proceso', '2026-11-22 16:03:35', '2026-11-26', NULL, 2, 'Preparación de mechas y vasos'),
(5, 'LUME-20261119-59C545D4', 7, 8, 23, 23, 23, 0, 23, 'Terminada', '2026-11-19 20:42:29', '2026-11-18', '2026-11-19 20:43:12', 1, NULL),
(6, 'LUME-20261121-A3283692', 5, 6, 2, 2, 2, 0, 2, 'Terminada', '2026-11-21 08:41:40', '2026-11-21', '2026-11-21 08:42:30', 1, NULL),
(7, 'LUME-20261121-F88B2076', 3, 3, 20, 20, 20, 0, 20, 'Terminada', '2026-11-21 08:47:14', '2026-11-21', '2026-11-21 08:48:06', 1, NULL),
(8, 'LUME-20261122-516D1307', 8, 9, 22, 22, 22, 0, 22, 'Terminada', '2026-11-22 15:43:27', '2026-11-22', '2026-11-22 15:44:32', 1, NULL),
(9, 'LUME-20261122-FD88E3D0', 7, 8, 11, 11, 11, 0, 11, 'Terminada', '2026-11-22 16:07:37', '2026-11-22', '2026-11-22 16:08:07', 1, NULL),
(10, 'LUME-20261123-3675C1FF', 9, 10, 12, 12, 12, 0, 12, 'Terminada', '2026-11-23 12:47:46', '2026-11-23', '2026-11-23 12:48:30', 1, NULL),
(11, 'DEMO-LUME-10', 10, 11, 10, 10, 10, 0, 10, 'Terminada', '2026-11-24 17:45:24', '2026-11-24', '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: lote y empaque ficticios; no valida seguridad real'),
(12, 'DEMO-LUME-11', 11, 12, 10, 10, 10, 0, 10, 'Terminada', '2026-11-24 17:45:24', '2026-11-24', '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: lote y empaque ficticios; no valida seguridad real'),
(13, 'DEMO-LUME-13', 13, 14, 10, 10, 10, 0, 10, 'Terminada', '2026-11-24 17:45:24', '2026-11-24', '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: lote y empaque ficticios; no valida seguridad real'),
(14, 'LUME-20261124-90BBCB9E', 14, 15, 30, 0, 0, 0, 0, 'Planeada', '2026-11-24 19:34:22', NULL, NULL, 1, NULL),
(15, 'LUME-20261124-7227A3D0', 14, 15, 30, 29, 29, 0, 29, 'Terminada', '2026-11-24 19:37:08', '2026-11-24', '2026-11-24 19:43:03', 1, NULL),
(16, 'LUME-20261126-AB5E0BB9', 13, 14, 123, 0, 0, 0, 0, 'Planeada', '2026-11-26 17:13:01', NULL, NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo` enum('Tarjeta (Sandbox)','Transferencia SPEI','Efectivo OXXO') NOT NULL,
  `transaccion_referencia` varchar(100) NOT NULL,
  `estado` enum('Aprobado','Pendiente','Rechazado') DEFAULT 'Aprobado',
  `fecha_pago` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id`, `pedido_id`, `monto`, `metodo`, `transaccion_referencia`, `estado`, `fecha_pago`) VALUES
(1, 1, 229.00, 'Tarjeta (Sandbox)', 'TXN-SANDBOX-0001', 'Aprobado', '2026-11-05 14:21:00'),
(2, 2, 412.20, 'Tarjeta (Sandbox)', 'TXN-SANDBOX-0002', 'Aprobado', '2026-11-12 16:46:00'),
(3, 3, 412.20, 'Transferencia SPEI', 'SPEI-SANDBOX-0003', 'Aprobado', '2026-11-18 10:20:00'),
(4, 10, 308.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-99AE57DD1FC04E05A055AF94', 'Aprobado', '2026-11-21 21:31:46'),
(5, 11, 1005.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-08FB532FA29C4CB5955448DE', 'Aprobado', '2026-11-21 21:38:01'),
(6, 12, 308.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-03BFC3EBE3344D62A46DC929', 'Aprobado', '2026-11-21 21:51:10'),
(7, 13, 308.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-6DA0654AE99741FFB0A19399', 'Aprobado', '2026-11-21 22:07:09'),
(8, 14, 298.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-9ABB73A045B34527AFE13B36', 'Aprobado', '2026-11-21 22:09:34'),
(9, 15, 527.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-33FB3DE2A8B34E3CB4AC8734', 'Aprobado', '2026-11-23 12:41:31'),
(10, 16, 298.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-CACFBC318CA548A6BF84E3E2', 'Aprobado', '2026-11-23 19:22:05'),
(11, 17, 318.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-9B1FD37FA56A46CF8FBF249C', 'Aprobado', '2026-11-24 18:06:17'),
(12, 18, 318.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-B203052E8A144E2EBA70DE2D', 'Aprobado', '2026-11-24 19:16:56'),
(13, 19, 6329.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-89AE1E9C89624A999B5490C7', 'Aprobado', '2026-11-24 19:45:25'),
(14, 20, 308.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-A800B5C8E47040C096098076', 'Aprobado', '2026-11-26 16:20:58'),
(15, 21, 766.00, 'Tarjeta (Sandbox)', 'TXN-DEMO-9AACC312FA364766871E3B67', 'Aprobado', '2026-11-26 16:35:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `numero_pedido` varchar(30) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) NOT NULL DEFAULT 0.00,
  `costo_envio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `estado_pago` enum('Pendiente','Pagado','Reembolsado','Fallido') DEFAULT 'Pendiente',
  `estado_pedido` enum('Pendiente de pago','Pagado','En preparación','Enviado','Entregado','Cancelado') DEFAULT 'Pendiente de pago',
  `nombre_destinatario` varchar(150) NOT NULL,
  `correo_destinatario` varchar(150) NOT NULL,
  `telefono_destinatario` varchar(30) NOT NULL,
  `direccion_envio` text NOT NULL,
  `ciudad_envio` varchar(100) NOT NULL,
  `estado_envio` varchar(100) NOT NULL,
  `codigo_postal` varchar(10) NOT NULL,
  `referencias_entrega` text DEFAULT NULL,
  `codigo_cupon` varchar(50) DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id`, `numero_pedido`, `cliente_id`, `subtotal`, `descuento`, `costo_envio`, `total`, `estado_pago`, `estado_pedido`, `nombre_destinatario`, `correo_destinatario`, `telefono_destinatario`, `direccion_envio`, `ciudad_envio`, `estado_envio`, `codigo_postal`, `referencias_entrega`, `codigo_cupon`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, '#0001', 1, 229.00, 0.00, 0.00, 229.00, 'Pagado', 'Entregado', 'Valeria Gómez', 'valeria@cliente.mx', '4774567890', 'Calle Madero 420, Col. Centro', 'León', 'Guanajuato', '37000', NULL, NULL, '2026-11-05 14:20:00', '2026-11-19 07:48:15'),
(2, '#0002', 2, 458.00, 45.80, 0.00, 412.20, 'Pagado', 'Enviado', 'Alejandro Ruíz', 'alejandro@cliente.mx', '3312345678', 'Av. Vallarta 1540, Col. Americana', 'Guadalajara', 'Jalisco', '44100', NULL, NULL, '2026-11-12 16:45:00', '2026-11-19 07:48:15'),
(3, '#0003', 3, 458.00, 45.80, 0.00, 412.20, 'Pagado', 'Entregado', 'Camila Fernández', 'camila@cliente.mx', '5512345678', 'Colima 230, Col. Roma Norte', 'CDMX', 'CDMX', '06700', NULL, NULL, '2026-11-18 10:15:00', '2026-11-19 20:30:27'),
(4, '#0004', 4, 219.00, 0.00, 0.00, 219.00, 'Pagado', 'En preparación', 'Daniela Morales', 'daniela@cliente.mx', '4779988776', 'Paseo del Moral 890, Col. Jardines del Moral', 'León', 'Guanajuato', '37160', NULL, NULL, '2026-11-19 07:10:00', '2026-11-21 08:45:10'),
(5, 'LUM-3369692D75E34D0E91DC', 7, 229.00, 0.00, 0.00, 229.00, 'Pagado', 'Entregado', 'regina', 'emi@lume.com', '65513253435', 'de las vigas, 115, San juna de dios', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-19 19:23:25', '2026-11-19 20:22:25'),
(6, 'LUM-D0A518EBD7E34D5D80C7', 8, 1912.00, 0.00, 0.00, 1912.00, 'Pagado', 'Entregado', 'ñ', 'ñ@jaj.com', '154646468', 'jbkk, 115, njhjhv', 'bjhk', 'nkjbk', '377005', NULL, NULL, '2026-11-19 20:31:20', '2026-11-19 20:32:15'),
(7, 'LUM-D4B7695DE4DB48AEB221', 7, 239.00, 0.00, 0.00, 239.00, 'Pagado', 'Entregado', 'emiliano', 'emi@lume.com', '4854468131', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 09:06:59', '2026-11-21 09:10:08'),
(8, 'LUM-69F48D883D654047BC6F', 7, 468.00, 0.00, 0.00, 468.00, 'Pendiente', 'Cancelado', 'dad', 'ada@anjbs.com', '615', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 09:21:58', '2026-11-21 21:56:44'),
(9, 'LUM-E803D88AFE14443FA681', 9, 717.00, 0.00, 0.00, 717.00, 'Pagado', 'Enviado', 'antonio', 'correo@lume.mx', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 11:43:01', '2026-11-21 11:46:45'),
(10, 'LUM-5728B0BB88384EA7AF07', 7, 229.00, 0.00, 79.00, 308.00, 'Pagado', 'Entregado', 'scsc', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 21:31:46', '2026-11-21 21:56:12'),
(11, 'LUM-3E93C1CDFBC140F786DC', 8, 926.00, 0.00, 79.00, 1005.00, 'Pagado', 'Entregado', 'scsc', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 21:38:01', '2026-11-21 21:56:18'),
(12, 'LUM-6B94E4C3AA8D4CA29F6E', 8, 229.00, 0.00, 79.00, 308.00, 'Pagado', 'Entregado', 'scsc', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 21:51:10', '2026-11-21 21:56:27'),
(13, 'LUM-1E7958EAFED74FB98382', 8, 229.00, 0.00, 79.00, 308.00, 'Pagado', 'Entregado', 'SFDVSV', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 22:07:09', '2026-11-22 14:58:02'),
(14, 'LUM-D8B045B9BC97473192D6', 8, 219.00, 0.00, 79.00, 298.00, 'Pagado', 'Entregado', 'scsc', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-21 22:09:34', '2026-11-21 23:02:22'),
(15, 'LUM-64D6D923AFFC481D8516', 11, 448.00, 0.00, 79.00, 527.00, 'Pagado', 'Entregado', 'Jose Garcia', 'jose@lume.com', '477526522555', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-23 12:41:31', '2026-11-23 12:49:55'),
(16, 'LUM-A53DEB263707479D80C1', 8, 219.00, 0.00, 79.00, 298.00, 'Pagado', 'Entregado', 'yhth', 'angel@lume.com', '47785456985', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-23 19:22:04', '2026-11-24 17:59:46'),
(17, 'LUM-E2D40E0470B04F36BC3E', 14, 239.00, 0.00, 79.00, 318.00, 'Pagado', 'Pagado', 'Karla', 'mena@gmail.com', '4771332071', 'Faro del puente de mita, 202a, El Faro', 'León', 'Gto.', '37353', NULL, NULL, '2026-11-24 18:06:17', '2026-11-24 18:06:17'),
(18, 'LUM-216F47C7C1C942A1853B', 8, 239.00, 0.00, 79.00, 318.00, 'Pagado', 'Pagado', 'regina', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-24 19:16:56', '2026-11-24 19:16:56'),
(19, 'LUM-EE3EB0CB0DCE4F60B3FB', 8, 6250.00, 0.00, 79.00, 6329.00, 'Pagado', 'Entregado', 'scsc', 'regina.ruizglez02@gmail.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-24 19:45:25', '2026-11-24 19:47:42'),
(20, 'LUM-A87D9DD72DDC4E13A2E2', 7, 229.00, 0.00, 79.00, 308.00, 'Pagado', 'Pagado', 'Emilio Ruizq', 'emi@lume.com', '4771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-26 16:20:58', '2026-11-26 16:20:58'),
(21, 'LUM-B8147EB6C7094535A2EA', 7, 687.00, 0.00, 79.00, 766.00, 'Pagado', 'Entregado', 'Emilio Ruizq', 'emi@lume.com', '+524771207898', 'de las vigas, 115, León (Guanajuato)', 'León', 'Gto.', '37480', NULL, NULL, '2026-11-26 16:35:21', '2026-11-26 17:09:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_detalles`
--

CREATE TABLE `pedido_detalles` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pedido_detalles`
--

INSERT INTO `pedido_detalles` (`id`, `pedido_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 1, 1, 229.00, 229.00),
(2, 2, 1, 1, 229.00, 229.00),
(3, 2, 2, 1, 229.00, 229.00),
(4, 3, 1, 1, 229.00, 229.00),
(5, 3, 2, 1, 229.00, 229.00),
(6, 4, 3, 1, 219.00, 219.00),
(7, 5, 2, 1, 229.00, 229.00),
(8, 6, 1, 1, 229.00, 229.00),
(9, 6, 2, 1, 229.00, 229.00),
(10, 6, 4, 2, 249.00, 498.00),
(11, 6, 5, 4, 239.00, 956.00),
(12, 7, 5, 1, 239.00, 239.00),
(13, 8, 2, 1, 229.00, 229.00),
(14, 8, 5, 1, 239.00, 239.00),
(15, 9, 2, 1, 229.00, 229.00),
(16, 9, 4, 1, 249.00, 249.00),
(17, 9, 5, 1, 239.00, 239.00),
(18, 10, 2, 1, 229.00, 229.00),
(19, 11, 1, 1, 229.00, 229.00),
(20, 11, 2, 1, 229.00, 229.00),
(21, 11, 3, 1, 219.00, 219.00),
(22, 11, 4, 1, 249.00, 249.00),
(23, 12, 2, 1, 229.00, 229.00),
(24, 13, 2, 1, 229.00, 229.00),
(25, 14, 3, 1, 219.00, 219.00),
(26, 15, 2, 1, 229.00, 229.00),
(27, 15, 3, 1, 219.00, 219.00),
(28, 16, 3, 1, 219.00, 219.00),
(29, 17, 5, 1, 239.00, 239.00),
(30, 18, 5, 1, 239.00, 239.00),
(31, 19, 14, 25, 250.00, 6250.00),
(32, 20, 2, 1, 229.00, 229.00),
(33, 21, 2, 3, 229.00, 687.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id` int(11) NOT NULL,
  `clave` varchar(80) NOT NULL,
  `modulo` varchar(50) NOT NULL,
  `descripcion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id`, `clave`, `modulo`, `descripcion`) VALUES
(1, 'proveedores.ver', 'Proveedores', 'Ver directorio de proveedores'),
(2, 'proveedores.crear', 'Proveedores', 'Registrar y editar proveedores'),
(3, 'compras.ver', 'Compras', 'Ver compras y recepciones'),
(4, 'compras.crear', 'Compras', 'Crear órdenes de compra'),
(5, 'compras.recibir', 'Compras', 'Confirmar recepción en inventario'),
(6, 'materias.ver', 'Inventario', 'Consultar inventario de materias primas'),
(7, 'materias.ajustar', 'Inventario', 'Ajustar existencias de materias primas'),
(8, 'productos.ver', 'Productos', 'Consultar catálogo de velas y recetas'),
(9, 'productos.crear', 'Productos', 'Crear velas y formular recetas'),
(10, 'produccion.ver', 'Producción', 'Consultar órdenes de producción y lotes'),
(11, 'produccion.crear', 'Producción', 'Lanzar y gestionar lotes de fabricación'),
(12, 'calidad.inspeccionar', 'Calidad', 'Realizar inspecciones de calidad y empaque'),
(13, 'terminado.ver', 'Inventario Terminado', 'Consultar velas terminadas y stock'),
(14, 'terminado.liberar', 'Inventario Terminado', 'Liberar velas aprobadas al inventario'),
(15, 'costos.ver', 'Costos', 'Ver desglose de costos unitarios y utilidades'),
(16, 'costos.editar', 'Costos', 'Actualizar costos y precios de venta'),
(17, 'gastos.gestionar', 'Gastos', 'Registrar gastos operativos e inversiones'),
(18, 'tienda.comprar', 'Tienda', 'Comprar en catálogo y gestionar carrito'),
(19, 'pedidos.ver_todos', 'Pedidos', 'Ver y gestionar todos los pedidos del taller'),
(20, 'pedidos.despachar', 'Pedidos', 'Preparar pedidos y registrar guías de envío'),
(21, 'clientes.ver', 'Clientes', 'Ver directorio y fidelización de clientes'),
(22, 'dashboard.ver', 'Dashboard', 'Consultar KPIs ejecutivos, ROI y gráficos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `produccion_consumos`
--

CREATE TABLE `produccion_consumos` (
  `id` int(11) NOT NULL,
  `orden_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `cantidad_requerida` decimal(12,3) NOT NULL,
  `cantidad_consumida` decimal(12,3) NOT NULL,
  `unidad` varchar(20) NOT NULL,
  `costo_unitario_historico` decimal(10,4) NOT NULL,
  `subtotal_costo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `produccion_consumos`
--

INSERT INTO `produccion_consumos` (`id`, `orden_id`, `material_id`, `cantidad_requerida`, `cantidad_consumida`, `unidad`, `costo_unitario_historico`, `subtotal_costo`) VALUES
(1, 5, 3, 46.000, 46.000, 'pza', 3.0000, 138.00),
(2, 6, 3, 4.000, 4.000, 'pza', 3.0000, 12.00),
(3, 6, 8, 49.916, 49.916, 'ml', 26.6619, 1330.86),
(4, 7, 2, 3000.000, 3000.000, 'ml', 9.3026, 27907.80),
(5, 8, 6, 242.000, 242.000, 'pza', 51.3701, 12431.56),
(6, 4, 2, 1500.000, 1500.000, 'ml', 9.3026, 13953.90),
(7, 9, 3, 22.000, 22.000, 'pza', 3.0000, 66.00),
(8, 10, 1, 144.000, 144.000, 'g', 0.0515, 7.42),
(9, 10, 4, 12.000, 12.000, 'pza', 28.0000, 336.00),
(10, 11, 15, 1500.000, 1500.000, 'g', 0.1398, 209.70),
(11, 11, 20, 10.000, 10.000, 'pza', 0.5000, 5.00),
(12, 11, 22, 10.000, 10.000, 'pza', 1.0000, 10.00),
(13, 11, 30, 20.000, 20.000, 'pza', 2.5000, 50.00),
(14, 11, 31, 10.000, 10.000, 'pza', 12.0000, 120.00),
(15, 11, 32, 10.000, 10.000, 'pza', 4.0000, 40.00),
(16, 11, 33, 10.000, 10.000, 'pza', 2.0000, 20.00),
(17, 12, 17, 600.000, 600.000, 'g', 0.1790, 107.40),
(18, 12, 18, 60.000, 60.000, 'ml', 0.8240, 49.44),
(19, 12, 23, 10.000, 10.000, 'pza', 0.5000, 5.00),
(20, 12, 34, 10.000, 10.000, 'pza', 8.0000, 80.00),
(21, 12, 30, 20.000, 20.000, 'pza', 2.5000, 50.00),
(22, 12, 35, 10.000, 10.000, 'pza', 2.0000, 20.00),
(23, 13, 16, 2500.000, 2500.000, 'g', 0.1490, 372.50),
(24, 13, 19, 100.000, 100.000, 'ml', 5.0000, 500.00),
(25, 13, 28, 20.000, 20.000, 'pza', 16.6300, 332.60),
(26, 13, 29, 10.000, 10.000, 'pza', 30.0000, 300.00),
(27, 13, 37, 10.000, 10.000, 'pza', 45.0000, 450.00),
(28, 13, 38, 10.000, 10.000, 'pza', 8.0000, 80.00),
(29, 13, 39, 10.000, 10.000, 'pza', 5.0000, 50.00),
(30, 15, 3, 30.000, 30.000, 'pza', 1.4990, 44.97),
(31, 15, 14, 480.000, 480.000, 'ml', 6.8312, 3278.98),
(32, 15, 28, 30.000, 30.000, 'pza', 17.0547, 511.64),
(33, 15, 40, 6000.000, 6000.000, 'g', 0.0300, 180.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `aroma` varchar(100) NOT NULL,
  `categoria_aroma` enum('Florales','Cítricas','Amaderadas','Dulces','Frescas') NOT NULL DEFAULT 'Florales',
  `presentacion` varchar(100) NOT NULL DEFAULT 'Vaso de vidrio 200 g',
  `descripcion` text NOT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `precio_venta` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tiempo_quemado` varchar(50) DEFAULT '40-45 horas',
  `destacado` tinyint(1) DEFAULT 1,
  `estado` enum('Borrador','Activo','Inactivo') DEFAULT 'Borrador',
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `aroma`, `categoria_aroma`, `presentacion`, `descripcion`, `imagen_url`, `precio_venta`, `tiempo_quemado`, `destacado`, `estado`, `fecha_creacion`) VALUES
(1, 'Vainilla & Ámbar', 'Vainilla & Ámbar', 'Dulces', '200 g · Vaso ámbar', 'Notas cálidas y envolventes de vainilla de Madagascar y ámbar dorado. Diseñada para crear una atmósfera íntima y relajante.', '/imagenes/productos/vainilla&ambar.jpeg', 229.00, '40-45 horas', 1, 'Activo', '2026-11-19 07:48:15'),
(2, 'Lavanda Serena', 'Lavanda Serena', 'Florales', '200 g · Vaso esmerilado', 'Esencia pura de flores de lavanda silvestre con un sutil fondo de manzanilla. Ideal para momentos de descanso y meditación.', '/imagenes/productos/lavandaserena.jpeg', 229.00, '40-45 horas', 1, 'Activo', '2026-11-19 07:48:15'),
(3, 'Cítricos & Bergamota', 'Cítricos & Bergamota', 'Cítricas', '200 g · Vaso blanco mate', 'Frescura vibrante con acordes de bergamota italiana, mandarina dulce y un toque chispeante de lima.', '/imagenes/productos/citricos&bergamota.jpeg', 219.00, '40-45 horas', 1, 'Activo', '2026-11-19 07:48:15'),
(4, 'Sándalo & Cedro', 'Sándalo & Cedro', 'Amaderadas', '200 g · Vaso café oscuro', 'Aroma místico y profundo con maderas nobles de cedro de Virginia y sándalo cremoso. Elegancia y sobriedad en cada rincón.', '/imagenes/productos/sandalo&cedro.jpeg', 249.00, '40-45 horas', 1, 'Activo', '2026-11-19 07:48:15'),
(5, 'Rosa & Peonía', 'Rosa & Peonía', 'Florales', '200 g · Vaso traslúcido', 'Bouquet romántico y sofisticado de pétalos de rosa fresca combinados con la delicadeza aterciopelada de la peonía.', '/imagenes/productos/rosa&peonia.jpeg', 239.00, '40-45 horas', 1, 'Activo', '2026-11-19 07:48:15'),
(7, 'sd', 'ass', 'Florales', 's', 'ss', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8aGzWE4Alv57vp_EGG28MVN8Ro9CALWmWnFiUXH3i20zco_Q5VPZ-k7td&s=10', 500.00, '5', 0, 'Inactivo', '2026-11-19 20:37:39'),
(8, 'Serenity', 'Dulce', 'Dulces', '120', 'Aroma Dulce con toques florales', 'https://i.etsystatic.com/22402628/r/il/ddce1e/4107337198/il_570xN.4107337198_gykv.jpg', 250.00, '12', 1, 'Inactivo', '2026-11-22 15:27:19'),
(9, 'ssssssssssssssssss', 'sss', 'Florales', 'ss', 'ss', NULL, 243.00, '23', 0, 'Inactivo', '2026-11-23 12:46:26'),
(10, 'Nube de Vainilla', 'Sin fragancia añadida', 'Dulces', '150 g - Vela escultórica', 'Vela escultórica elaborada con cera APF y acabado decorativo mediante molde reutilizable.', '/imagenes/productos/nuve de vainilla.jpeg', 179.00, 'Pendiente de pruebas', 0, 'Activo', '2026-11-24 17:28:37'),
(11, 'Jardín Cítrico', 'Cítrico', 'Cítricas', '60 g de mezcla + 6 ml de esencia', 'Piezas aromáticas de cera sólida para quemadores de wax melts, elaboradas artesanalmente.', '/imagenes/productos/wax melts.jpeg', 99.00, 'No aplica', 0, 'Activo', '2026-11-24 17:28:37'),
(12, 'Caricia de Coco', 'Coco', 'Dulces', '131 g', 'Vela de masaje', '/imagenes/productos/caricia de coco.jpeg', 279.00, 'Pendiente de validación', 0, 'Activo', '2026-11-24 17:28:37'),
(13, 'Crea & Aromatiza', 'Personalizable', 'Frescas', 'Kit DIY para elaborar dos velas', 'Kit artesanal que incluye cera, esencia, recipientes, pabilos, accesorios e instrucciones para elaborar dos velas pequeñas.', '/imagenes/productos/kitDIY.jpeg', 399.00, 'No aplica', 0, 'Activo', '2026-11-24 17:28:37'),
(14, 'Vela C', 'Rosa', 'Florales', 'vaso de 200 gr', 'Vela rosa', 'http://127.0.0.1:5000/api/productos-recetas/imagenes/10b87879c75741969aaa500125cca0b9.jpg', 250.00, '30', 0, 'Activo', '2026-11-24 19:31:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `nombre_proveedor` varchar(150) NOT NULL,
  `persona_contacto` varchar(150) DEFAULT NULL,
  `telefono` varchar(30) NOT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `materiales_suministra` varchar(255) NOT NULL,
  `precio_referencia` varchar(100) DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id`, `nombre_proveedor`, `persona_contacto`, `telefono`, `correo`, `direccion`, `materiales_suministra`, `precio_referencia`, `estado`, `fecha_registro`) VALUES
(1, 'Ceras Naturales del Bajío', 'Carlos Morales', '4776536551', 'contacto@cerasbajio.mx', 'Parque Industrial Las Colinas, León, Gto.', 'Cera de soya', '$24 / unidad', 'Activo', '2026-11-19 07:48:15'),
(2, 'Esencias y Perfumería Fina', 'Mariana Rivera', '4771234567', 'ventas@esenciasfinas.com', 'Blvd. Aeropuerto 1200, León, Gto.', 'Esencias aromáticas', '$16 / unidad', 'Activo', '2026-11-19 07:48:15'),
(3, 'Mechas e Insumos Textiles', 'Juan Peña', '4779876543', 'jpena@mechasartesanales.mx', 'Zona Centro, León, Gto.', 'Mechas de algodón', '$3 / unidad', 'Activo', '2026-11-19 07:48:15'),
(4, 'Vidriería y Cristales de México', 'Laura Torres', '4775554321', 'pedidos@vidrieriamex.com', 'Av. México 450, Guadalajara, Jal.', 'Recipientes de vidrio', '$28 / unidad', 'Activo', '2026-11-19 07:48:15'),
(5, 'Imprenta y Etiquetas de León', 'Pedro Méndez', '4772223344', 'contacto@etiquetasleon.mx', 'Col. Obregón, León, Gto.', 'Etiquetas', '$4 / unidad', 'Activo', '2026-11-19 07:48:15'),
(6, 'Empaques y Cajas Ecológicas', 'Sofía Ramos', '4773335566', 'sramos@cajasverdes.mx', 'Parque Stiva, León, Gto.', 'Cajas de empaque', NULL, 'Activo', '2026-11-19 07:48:15'),
(7, 'ss', 'ssd', '23', 'regina.ruizglez02@gmail.com', 'de las vigas 115', 'cersd', '23', 'Inactivo', '2026-11-21 22:34:27'),
(8, 'sdsds', 'dwad', '4771207898', 'regina.ruizglez02@gmail.com', 'de las vigas 115', 'sdsds', '23', 'Inactivo', '2026-11-22 15:12:06'),
(9, 'Prueba', 'Claudia', '47785632514', 'claudia@gmail.com', 'de las vigas 115', 'Cera', '298', 'Activo', '2026-11-23 12:42:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recepciones`
--

CREATE TABLE `recepciones` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `fecha_recepcion` datetime DEFAULT current_timestamp(),
  `usuario_id` int(11) NOT NULL,
  `observaciones` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recepciones`
--

INSERT INTO `recepciones` (`id`, `compra_id`, `fecha_recepcion`, `usuario_id`, `observaciones`) VALUES
(1, 1, '2026-11-19 07:48:15', 1, 'Recibido en excelente estado'),
(2, 2, '2026-11-19 07:48:15', 1, 'Esencias selladas correctamente'),
(3, 3, '2026-11-19 07:48:15', 1, 'Mechas recibidas completas'),
(4, 5, '2026-11-19 09:14:06', 1, 'Material recibido correctamente'),
(5, 6, '2026-11-19 09:32:29', 1, 'recibida'),
(6, 7, '2026-11-19 09:36:26', 1, NULL),
(7, 8, '2026-11-19 09:43:45', 1, NULL),
(8, 9, '2026-11-19 09:44:27', 1, NULL),
(9, 10, '2026-11-19 09:49:05', 1, NULL),
(10, 11, '2026-11-19 09:49:55', 1, NULL),
(11, 4, '2026-11-19 17:03:07', 1, NULL),
(12, 12, '2026-11-19 20:35:34', 1, NULL),
(13, 13, '2026-11-21 08:46:53', 1, NULL),
(14, 14, '2026-11-22 15:17:07', 1, ''),
(15, 15, '2026-11-23 12:43:34', 1, ''),
(16, 16, '2026-11-23 12:44:31', 1, ''),
(17, 17, '2026-11-23 23:32:37', 1, ''),
(18, 18, '2026-11-23 23:36:50', 1, ''),
(19, 20, '2026-11-23 23:37:39', 1, ''),
(20, 19, '2026-11-23 23:37:42', 1, ''),
(21, 21, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(22, 22, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(23, 23, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(24, 24, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(25, 25, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(26, 26, '2026-11-24 17:45:24', 1, 'SIMULACION ACADEMICA: recepcion completa'),
(28, 28, '2026-11-24 18:11:24', 1, ''),
(29, 29, '2026-11-24 19:26:35', 1, ''),
(30, 30, '2026-11-24 19:35:58', 1, ''),
(31, 31, '2026-11-24 19:37:01', 1, '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recetas`
--

CREATE TABLE `recetas` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `version` int(11) NOT NULL DEFAULT 1,
  `descripcion` varchar(255) DEFAULT NULL,
  `costo_materiales_estimado` decimal(10,4) NOT NULL DEFAULT 0.0000,
  `activa` tinyint(1) DEFAULT 1,
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recetas`
--

INSERT INTO `recetas` (`id`, `producto_id`, `version`, `descripcion`, `costo_materiales_estimado`, `activa`, `fecha_creacion`) VALUES
(1, 1, 1, 'Fórmula clásica Vainilla & Ámbar 200g', 84.9747, 1, '2026-11-19 07:48:15'),
(2, 2, 1, 'Fórmula clásica Lavanda Serena 200g', 84.9747, 1, '2026-11-19 07:48:15'),
(3, 3, 1, 'Fórmula fresca Cítricos & Bergamota 200g', 84.9747, 1, '2026-11-19 07:48:15'),
(5, 5, 1, 'Fórmula floral Rosa & Peonía 200g', 84.9747, 1, '2026-11-19 07:48:15'),
(6, 5, 3, NULL, 668.4257, 0, '2026-11-19 10:00:09'),
(7, 4, 2, NULL, 84.9747, 1, '2026-11-19 20:36:33'),
(8, 7, 1, 'wqw', 2.9980, 1, '2026-11-19 20:39:42'),
(9, 8, 1, NULL, 132.0000, 1, '2026-11-22 15:27:48'),
(10, 9, 1, 'w', 26.7797, 1, '2026-11-23 12:46:58'),
(11, 10, 1, 'Preparar molde, fundir cera APF, colorear, verter, enfriar, desmoldar, inspeccionar y empacar.', 45.4700, 1, '2026-11-24 17:28:52'),
(12, 11, 1, 'Fundir mezcla, añadir esencia y colorante, llenar moldes, enfriar, desmoldar, pesar y sellar.', 31.1840, 1, '2026-11-24 17:28:52'),
(13, 12, 1, 'Fórmula experimental no validada. Requiere evaluación de estabilidad, temperatura y seguridad cutánea antes de su fabricación comercial.', 110.4000, 1, '2026-11-24 17:28:52'),
(14, 13, 1, 'Pesar y dosificar insumos, organizar recipientes y accesorios, incluir instrucciones, verificar contenido y empaquetar.', 208.5100, 1, '2026-11-24 17:28:52'),
(15, 14, 1, NULL, 37.3130, 1, '2026-11-24 19:33:36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `receta_detalles`
--

CREATE TABLE `receta_detalles` (
  `id` int(11) NOT NULL,
  `receta_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `cantidad_por_vela` decimal(10,3) NOT NULL,
  `unidad` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `receta_detalles`
--

INSERT INTO `receta_detalles` (`id`, `receta_id`, `material_id`, `cantidad_por_vela`, `unidad`) VALUES
(13, 6, 8, 24.958, 'ml'),
(14, 6, 3, 2.000, 'pza'),
(17, 8, 3, 2.000, 'pza'),
(20, 9, 6, 11.000, 'pza'),
(21, 10, 1, 12.000, 'g'),
(22, 10, 4, 1.000, 'pza'),
(38, 1, 1, 200.000, 'g'),
(39, 2, 1, 200.000, 'g'),
(40, 3, 1, 200.000, 'g'),
(41, 7, 1, 200.000, 'g'),
(42, 5, 1, 200.000, 'g'),
(43, 1, 3, 1.000, 'pza'),
(44, 2, 3, 1.000, 'pza'),
(45, 3, 3, 1.000, 'pza'),
(46, 7, 3, 1.000, 'pza'),
(47, 5, 3, 1.000, 'pza'),
(48, 1, 4, 1.000, 'pza'),
(49, 2, 4, 1.000, 'pza'),
(50, 3, 4, 1.000, 'pza'),
(51, 7, 4, 1.000, 'pza'),
(52, 5, 4, 1.000, 'pza'),
(53, 1, 5, 1.000, 'pza'),
(54, 2, 5, 1.000, 'pza'),
(55, 3, 5, 1.000, 'pza'),
(56, 7, 5, 1.000, 'pza'),
(57, 5, 5, 1.000, 'pza'),
(58, 1, 6, 1.000, 'pza'),
(59, 2, 6, 1.000, 'pza'),
(60, 3, 6, 1.000, 'pza'),
(61, 7, 6, 1.000, 'pza'),
(62, 5, 6, 1.000, 'pza'),
(69, 1, 10, 16.000, 'ml'),
(70, 2, 11, 16.000, 'ml'),
(71, 3, 12, 16.000, 'ml'),
(72, 7, 13, 16.000, 'ml'),
(73, 5, 14, 16.000, 'ml'),
(74, 11, 15, 150.000, 'g'),
(75, 11, 20, 1.000, 'pza'),
(76, 11, 22, 1.000, 'pza'),
(77, 11, 30, 2.000, 'pza'),
(78, 11, 31, 1.000, 'pza'),
(79, 11, 32, 1.000, 'pza'),
(80, 11, 33, 1.000, 'pza'),
(81, 12, 17, 60.000, 'g'),
(82, 12, 18, 6.000, 'ml'),
(83, 12, 23, 1.000, 'pza'),
(84, 12, 34, 1.000, 'pza'),
(85, 12, 30, 2.000, 'pza'),
(86, 12, 35, 1.000, 'pza'),
(88, 13, 16, 100.000, 'g'),
(89, 13, 24, 20.000, 'g'),
(90, 13, 25, 10.000, 'g'),
(91, 13, 26, 1.000, 'g'),
(92, 13, 27, 1.000, 'pza'),
(93, 13, 21, 1.000, 'pza'),
(94, 13, 30, 2.000, 'pza'),
(95, 13, 36, 1.000, 'pza'),
(103, 14, 16, 250.000, 'g'),
(104, 14, 19, 10.000, 'ml'),
(105, 14, 28, 2.000, 'pza'),
(106, 14, 29, 1.000, 'pza'),
(107, 14, 37, 1.000, 'pza'),
(108, 14, 38, 1.000, 'pza'),
(109, 14, 39, 1.000, 'pza'),
(110, 15, 40, 200.000, 'g'),
(111, 15, 14, 16.000, 'ml'),
(112, 15, 28, 1.000, 'pza'),
(113, 15, 3, 1.000, 'pza');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `resenas`
--

CREATE TABLE `resenas` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `calificacion` int(11) NOT NULL CHECK (`calificacion` between 1 and 5),
  `comentario` text DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `resenas`
--

INSERT INTO `resenas` (`id`, `producto_id`, `cliente_id`, `calificacion`, `comentario`, `fecha`) VALUES
(1, 1, 1, 5, 'El aroma de vainilla es espectacular, no hostiga y dura encendida horas.', '2026-11-09 18:00:00'),
(2, 2, 2, 5, 'Excelente presentación artesanal, el vaso esmerilado es precioso.', '2026-11-15 12:30:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`, `descripcion`, `fecha_creacion`) VALUES
(1, 'Administrador', 'Acceso completo a todos los módulos, reportes y configuraciones', '2026-11-19 07:48:15'),
(2, 'Operador de producción', 'Gestión operativa de recetas, materias primas, producción y calidad', '2026-11-19 07:48:15'),
(3, 'Encargado de ventas', 'Gestión de catálogo, pedidos, despachos, clientes y fidelización', '2026-11-19 07:48:15'),
(4, 'Cliente', 'Acceso a tienda en línea, carrito, checkout y pedidos propios', '2026-11-19 07:48:15');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles_permisos`
--

CREATE TABLE `roles_permisos` (
  `rol_id` int(11) NOT NULL,
  `permiso_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles_permisos`
--

INSERT INTO `roles_permisos` (`rol_id`, `permiso_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(3, 8),
(3, 13),
(3, 19),
(3, 20),
(3, 21),
(4, 18);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `rol_id` int(11) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` datetime DEFAULT current_timestamp(),
  `ultimo_acceso` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `rol_id`, `nombre_completo`, `correo`, `telefono`, `password_hash`, `estado`, `fecha_registro`, `ultimo_acceso`) VALUES
(1, 1, 'Administradora LUMÉ', 'admin@lume.mx', '4771234567', 'scrypt:32768:8:1$uOosZEcnx8txquL7$f932852a2fa6ace69b4a739717df501e6f7f8cac43c7e432010553ee7b9f3b8cf98d772a5bae37ed5b37705c44321904ae216c6c545da8db7a5ada998d514c18', 'Activo', '2026-11-19 07:48:15', '2026-11-19 08:01:57'),
(2, 2, 'Elena Rostro (Producción)', 'produccion@lume.mx', '4772345678', 'scrypt:32768:8:1$B6xjxIN4zbUXieci$13794c85973d352ac05078adba46ebef0e2a7c7331b48f792802eaf7f35ad3d0297b5b576540824f85188a1a493e78852ee601265fb8f98a4d872f6db7d6fd11', 'Activo', '2026-11-19 07:48:15', NULL),
(3, 3, 'Mateo Silveira (Ventas)', 'ventas@lume.mx', '4773456789', 'scrypt:32768:8:1$AJQNQH1x8qIHk3rQ$97ab19376abf4b438c48e4d75725212cc12a2bb3b910db4b88e51686b0b6c43c4f2c8662a7ddc2fab0dcbe228de569da875ae9ed47a477d3c8270f75049b4662', 'Activo', '2026-11-19 07:48:15', NULL),
(4, 4, 'Valeria Gómez', 'valeria@cliente.mx', '4774567890', 'scrypt:32768:8:1$RFUR8Zv76B4sVKMt$9a1e0c6b2d1ec2bd40860de1c98d8370da46d138b68500178435ea129165d8659c49c77043dc334ca350805bb29c92cf669722a13c00d4fb2ac377131b19e59a', 'Activo', '2026-11-19 07:48:15', NULL),
(5, 4, 'Alejandro Ruíz', 'alejandro@cliente.mx', '3312345678', 'scrypt:32768:8:1$RFUR8Zv76B4sVKMt$9a1e0c6b2d1ec2bd40860de1c98d8370da46d138b68500178435ea129165d8659c49c77043dc334ca350805bb29c92cf669722a13c00d4fb2ac377131b19e59a', 'Activo', '2026-11-19 07:48:15', NULL),
(6, 4, 'Camila Fernández', 'camila@cliente.mx', '5512345678', 'scrypt:32768:8:1$RFUR8Zv76B4sVKMt$9a1e0c6b2d1ec2bd40860de1c98d8370da46d138b68500178435ea129165d8659c49c77043dc334ca350805bb29c92cf669722a13c00d4fb2ac377131b19e59a', 'Activo', '2026-11-19 07:48:15', NULL),
(7, 4, 'Daniela Morales', 'daniela@cliente.mx', '4779988776', 'scrypt:32768:8:1$RFUR8Zv76B4sVKMt$9a1e0c6b2d1ec2bd40860de1c98d8370da46d138b68500178435ea129165d8659c49c77043dc334ca350805bb29c92cf669722a13c00d4fb2ac377131b19e59a', 'Activo', '2026-11-19 07:48:15', NULL),
(8, 4, 'Regina Ruiz Gonzalez', 'regina.ruizglez02@gmail.com', '4771207898', 'scrypt:32768:8:1$HgPfk3oafLtcLlRQ$ddf858651633746c8cb5b01519315bfb3ed10c17735274bf02590f43acf1e84e42b6f121dd792bb2fbf9c540813404b1395d9cff546a9d4e3fb0487a32cbb203', 'Activo', '2026-11-19 17:32:44', NULL),
(10, 1, 'Administrador LUMÉ', 'admini@lume.mx', NULL, 'scrypt:32768:8:1$MYAjgM0M494FAO8v$221b416212a638528a6711e8e10439f0d0e104ff958b30ba135fdaaaf5ae1e897f4666924917a290d85779706a98779da67664c6f1e89ad8fc93b5e6093df8d5', 'Activo', '2026-11-19 17:36:35', '2026-11-26 17:41:57'),
(11, 4, 'Emilio Ruizq', 'emi@lume.com', '455963652', 'scrypt:32768:8:1$YlvNVnMkmvEJMIdL$3b9ba0b91f004db4b20adedc7f24d4814a7451fca1207e0be1322e601eca15c39e23caf8379f1931a1550b4454dc0ec6f4601af6ae795b7c69b37ffeabe01249', 'Activo', '2026-11-19 18:42:45', '2026-11-26 16:35:59'),
(12, 4, 'Angle Fernandez', 'angel@lume.com', '1565554551251', 'scrypt:32768:8:1$CXxsBj1ynJVBOVeH$6ee3b3a7511a079945ed428d94e072b607353990364a985999e904d3637f8e4678d0a2e444dc1af8403f02cd755e5d3283e034d1c29ea4113020689a400421f6', 'Activo', '2026-11-19 19:06:59', '2026-11-26 17:41:45'),
(13, 4, 'antonio garcia', 'antonio@correo.com', '4775425198', 'scrypt:32768:8:1$cbFyFQNe5V4v2PTj$542c9879c8591e07abdc44d8d76b911c1ac194eef505ecee2a08214d03eaab37017c22422a5d02b42e6b733e6ee24c4b9dad158afa354e6f606a89a418526a7b', 'Inactivo', '2026-11-21 11:41:34', '2026-11-21 11:48:01'),
(14, 4, 'Regina Ruiz Gonzalez', 'regina.ruiz02@gmail.com', '4771207898', 'scrypt:32768:8:1$nVOtxtStS0J55gZw$d4ab1f412b9f5b39e7da565c3479ba03f8b89b8ac4226b3910b824e0d655e6a767d9dc53ab2625abed083d240169b5a845cebc79193260ffaba46dc209948bf1', 'Activo', '2026-11-22 15:02:14', NULL),
(15, 4, 'Jose Garcia', 'jose@lume.com', '477120589685', 'scrypt:32768:8:1$hTyGXO0wR7AWXQIm$c4a1298aed821b68612264808d3e2fc6f9b265cf4deb4580d61c59b640d39becf894a057e0476b7937bed9df79552946d4ca75c8ad4a7824f5e5210430e65c43', 'Activo', '2026-11-23 12:40:39', '2026-11-23 12:40:46'),
(16, 4, 'Juliana Rangel', 'juliana@lume.mx', '47752145563', 'scrypt:32768:8:1$xkmYisTH2UBVQ7Xv$d22492c2c0e525fa6648207a10840804295a128706269a55e9b7e55a834bb3de26ae667a221dd50698af917610394c67f147a13590bf6290257e481269fb03e0', 'Activo', '2026-11-23 19:20:02', NULL),
(17, 4, 'Regina Ruiz Gonzalez', 'reginaz02@gmail.com', '+524771207898', 'scrypt:32768:8:1$CBBS8D1bgkpEoSsY$fcd5b853e52616eab51fc1649951062dbfb566f54e7ccdbdf8fa3340d8ef881ecbbc9f629662a3645b48b2a1ad396181f19dd51abd96bf56068b23ec138af094', 'Activo', '2026-11-23 19:20:46', NULL),
(18, 4, 'Karla Mena', 'mena@gmail.com', '4771332071', 'scrypt:32768:8:1$zdW2rnnR71A4ZmsL$c55a6afbe5b88b6192e53846a23c5c83a7123bdfef8f398b71cf55a7aae8859f8091b5bef10ac722d3f909cd4126ebbb8ec6c2f3be29f011341e09fae702a617', 'Activo', '2026-11-24 18:04:22', '2026-11-24 18:06:57'),
(19, 4, 'Regina Ruiz Gonzalez', 'regina.ruizglez03@gmail.com', '+524771207898', 'scrypt:32768:8:1$lbdsVN8IohqGiAkU$b0e5350dc6c6b8085b41a1fbab6305646d3f7624e56736e67c6b605a82c7381a44549531c31a410edaf1944fe820226ce8e6a3225580a70077ec62ca2576f705', 'Activo', '2026-11-24 19:13:33', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_aud_usuario` (`usuario_id`);

--
-- Indices de la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `carrito_detalles`
--
ALTER TABLE `carrito_detalles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_carrito_producto` (`carrito_id`,`producto_id`),
  ADD KEY `fk_cdet_producto` (`producto_id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `folio` (`folio`),
  ADD KEY `fk_compras_proveedor` (`proveedor_id`),
  ADD KEY `fk_compras_usuario` (`usuario_id`);

--
-- Indices de la tabla `compras_nuevas_lume`
--
ALTER TABLE `compras_nuevas_lume`
  ADD PRIMARY KEY (`material`);

--
-- Indices de la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_cd_compra` (`compra_id`),
  ADD KEY `fk_cd_material` (`material_id`);

--
-- Indices de la tabla `costos_produccion`
--
ALTER TABLE `costos_produccion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `empaquetados`
--
ALTER TABLE `empaquetados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orden_id` (`orden_id`),
  ADD KEY `fk_emp_responsable` (`responsable_id`);

--
-- Indices de la tabla `envios`
--
ALTER TABLE `envios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pedido_id` (`pedido_id`),
  ADD KEY `fk_envio_usuario` (`despachado_por_id`);

--
-- Indices de la tabla `gastos_operativos`
--
ALTER TABLE `gastos_operativos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_go_usuario` (`usuario_id`);

--
-- Indices de la tabla `inspecciones_calidad`
--
ALTER TABLE `inspecciones_calidad`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orden_id` (`orden_id`),
  ADD KEY `fk_ic_inspector` (`inspector_id`);

--
-- Indices de la tabla `inventario_terminado`
--
ALTER TABLE `inventario_terminado`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `inversiones_capital`
--
ALTER TABLE `inversiones_capital`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `materiales`
--
ALTER TABLE `materiales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`),
  ADD KEY `idx_materiales_estado` (`estado`);

--
-- Indices de la tabla `movimientos_inventario_terminado`
--
ALTER TABLE `movimientos_inventario_terminado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_mit_producto` (`producto_id`),
  ADD KEY `fk_mit_usuario` (`usuario_id`),
  ADD KEY `idx_mov_it_fecha` (`fecha`);

--
-- Indices de la tabla `movimientos_materiales`
--
ALTER TABLE `movimientos_materiales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_mov_material` (`material_id`),
  ADD KEY `fk_mov_usuario` (`usuario_id`),
  ADD KEY `idx_mov_mat_fecha` (`fecha`);

--
-- Indices de la tabla `ordenes_produccion`
--
ALTER TABLE `ordenes_produccion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_lote` (`numero_lote`),
  ADD KEY `fk_op_producto` (`producto_id`),
  ADD KEY `fk_op_receta` (`receta_id`),
  ADD KEY `fk_op_responsable` (`responsable_id`),
  ADD KEY `idx_ordenes_etapa` (`etapa`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pago_pedido` (`pedido_id`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_pedido` (`numero_pedido`),
  ADD KEY `fk_pedido_cliente` (`cliente_id`),
  ADD KEY `idx_pedidos_estado` (`estado_pedido`,`estado_pago`);

--
-- Indices de la tabla `pedido_detalles`
--
ALTER TABLE `pedido_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pdet_pedido` (`pedido_id`),
  ADD KEY `fk_pdet_producto` (`producto_id`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clave` (`clave`);

--
-- Indices de la tabla `produccion_consumos`
--
ALTER TABLE `produccion_consumos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pc_orden` (`orden_id`),
  ADD KEY `fk_pc_material` (`material_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_productos_estado` (`estado`,`destacado`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `recepciones`
--
ALTER TABLE `recepciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `compra_id` (`compra_id`),
  ADD KEY `fk_recepcion_usuario` (`usuario_id`);

--
-- Indices de la tabla `recetas`
--
ALTER TABLE `recetas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_producto_version` (`producto_id`,`version`);

--
-- Indices de la tabla `receta_detalles`
--
ALTER TABLE `receta_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rd_receta` (`receta_id`),
  ADD KEY `fk_rd_material` (`material_id`);

--
-- Indices de la tabla `resenas`
--
ALTER TABLE `resenas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_res_producto` (`producto_id`),
  ADD KEY `fk_res_cliente` (`cliente_id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `roles_permisos`
--
ALTER TABLE `roles_permisos`
  ADD PRIMARY KEY (`rol_id`,`permiso_id`),
  ADD KEY `fk_rp_permiso` (`permiso_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `fk_usuario_rol` (`rol_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `carritos`
--
ALTER TABLE `carritos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `carrito_detalles`
--
ALTER TABLE `carrito_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT de la tabla `costos_produccion`
--
ALTER TABLE `costos_produccion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `empaquetados`
--
ALTER TABLE `empaquetados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `envios`
--
ALTER TABLE `envios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `gastos_operativos`
--
ALTER TABLE `gastos_operativos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `inspecciones_calidad`
--
ALTER TABLE `inspecciones_calidad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `inventario_terminado`
--
ALTER TABLE `inventario_terminado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inversiones_capital`
--
ALTER TABLE `inversiones_capital`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `materiales`
--
ALTER TABLE `materiales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `movimientos_inventario_terminado`
--
ALTER TABLE `movimientos_inventario_terminado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de la tabla `movimientos_materiales`
--
ALTER TABLE `movimientos_materiales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT de la tabla `ordenes_produccion`
--
ALTER TABLE `ordenes_produccion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `pedido_detalles`
--
ALTER TABLE `pedido_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `produccion_consumos`
--
ALTER TABLE `produccion_consumos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `recepciones`
--
ALTER TABLE `recepciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `recetas`
--
ALTER TABLE `recetas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `receta_detalles`
--
ALTER TABLE `receta_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT de la tabla `resenas`
--
ALTER TABLE `resenas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD CONSTRAINT `fk_aud_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD CONSTRAINT `fk_carro_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `carrito_detalles`
--
ALTER TABLE `carrito_detalles`
  ADD CONSTRAINT `fk_cdet_carrito` FOREIGN KEY (`carrito_id`) REFERENCES `carritos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cdet_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `fk_cliente_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `fk_compras_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`),
  ADD CONSTRAINT `fk_compras_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  ADD CONSTRAINT `fk_cd_compra` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cd_material` FOREIGN KEY (`material_id`) REFERENCES `materiales` (`id`);

--
-- Filtros para la tabla `costos_produccion`
--
ALTER TABLE `costos_produccion`
  ADD CONSTRAINT `fk_cp_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `empaquetados`
--
ALTER TABLE `empaquetados`
  ADD CONSTRAINT `fk_emp_orden` FOREIGN KEY (`orden_id`) REFERENCES `ordenes_produccion` (`id`),
  ADD CONSTRAINT `fk_emp_responsable` FOREIGN KEY (`responsable_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `envios`
--
ALTER TABLE `envios`
  ADD CONSTRAINT `fk_envio_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `fk_envio_usuario` FOREIGN KEY (`despachado_por_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `gastos_operativos`
--
ALTER TABLE `gastos_operativos`
  ADD CONSTRAINT `fk_go_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `inspecciones_calidad`
--
ALTER TABLE `inspecciones_calidad`
  ADD CONSTRAINT `fk_ic_inspector` FOREIGN KEY (`inspector_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_ic_orden` FOREIGN KEY (`orden_id`) REFERENCES `ordenes_produccion` (`id`);

--
-- Filtros para la tabla `inventario_terminado`
--
ALTER TABLE `inventario_terminado`
  ADD CONSTRAINT `fk_it_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `movimientos_inventario_terminado`
--
ALTER TABLE `movimientos_inventario_terminado`
  ADD CONSTRAINT `fk_mit_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `fk_mit_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `movimientos_materiales`
--
ALTER TABLE `movimientos_materiales`
  ADD CONSTRAINT `fk_mov_material` FOREIGN KEY (`material_id`) REFERENCES `materiales` (`id`),
  ADD CONSTRAINT `fk_mov_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `ordenes_produccion`
--
ALTER TABLE `ordenes_produccion`
  ADD CONSTRAINT `fk_op_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `fk_op_receta` FOREIGN KEY (`receta_id`) REFERENCES `recetas` (`id`),
  ADD CONSTRAINT `fk_op_responsable` FOREIGN KEY (`responsable_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `fk_pago_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `pedido_detalles`
--
ALTER TABLE `pedido_detalles`
  ADD CONSTRAINT `fk_pdet_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pdet_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `produccion_consumos`
--
ALTER TABLE `produccion_consumos`
  ADD CONSTRAINT `fk_pc_material` FOREIGN KEY (`material_id`) REFERENCES `materiales` (`id`),
  ADD CONSTRAINT `fk_pc_orden` FOREIGN KEY (`orden_id`) REFERENCES `ordenes_produccion` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `recepciones`
--
ALTER TABLE `recepciones`
  ADD CONSTRAINT `fk_recepcion_compra` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`),
  ADD CONSTRAINT `fk_recepcion_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `recetas`
--
ALTER TABLE `recetas`
  ADD CONSTRAINT `fk_receta_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `receta_detalles`
--
ALTER TABLE `receta_detalles`
  ADD CONSTRAINT `fk_rd_material` FOREIGN KEY (`material_id`) REFERENCES `materiales` (`id`),
  ADD CONSTRAINT `fk_rd_receta` FOREIGN KEY (`receta_id`) REFERENCES `recetas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `resenas`
--
ALTER TABLE `resenas`
  ADD CONSTRAINT `fk_res_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `fk_res_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `roles_permisos`
--
ALTER TABLE `roles_permisos`
  ADD CONSTRAINT `fk_rp_permiso` FOREIGN KEY (`permiso_id`) REFERENCES `permisos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rp_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
