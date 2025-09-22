-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 22-09-2025 a las 21:46:47
-- Versión del servidor: 8.0.43-0ubuntu0.24.04.1
-- Versión de PHP: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `refills`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `operators`
--

CREATE TABLE `operators` (
  `id` bigint NOT NULL,
  `code` varchar(30) COLLATE utf8mb3_spanish_ci NOT NULL,
  `name` varchar(30) COLLATE utf8mb3_spanish_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `description` text COLLATE utf8mb3_spanish_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Tabla de los Operadores del Sistema';

--
-- Volcado de datos para la tabla `operators`
--

INSERT INTO `operators` (`id`, `code`, `name`, `image`, `description`) VALUES
(1, 'DF54SRFSDFDS', 'Movistar', 'http://5.78.73.87/Refills/Operators/operador_1.png', 'Operador Movistar con confianza.'),
(2, '55RRFFT55TGGÑK5P5O', 'Claro', 'http://5.78.73.87/Refills/Operators/Claro.png', 'Tu Claro Amigo!'),
(3, 'DE33DÑK9I4WR4N4', 'Wom', 'http://5.78.73.87/Refills/Operators/wom.png', 'Pásate a WOM..'),
(4, '34EEMEJ875OO5NO85', 'Tigo', 'http://5.78.73.87/Refills/Operators/tigo.png', 'Tigo Nos Une!'),
(5, '2112J3HYY4I7I', 'Etb', 'http://5.78.73.87/Refills/Operators/etb.png', 'Lo mejor de lo mejor!'),
(7, 'FDYR9R4JFF4OFS', 'Comunicaciones-Prueba', 'http://5.78.73.87/Refills/Operators/tigo.png', 'Empresa de comunicaciones!'),
(8, '445534MICM54L', 'Uff', 'http://5.78.73.87/Refills/Operators/uff.png', 'Empresa de comunicaciones Uff de la región!'),
(9, 'FDW4IRER4NTTV54', 'Operador Prueba', 'http://5.78.73.87/Refills/Operators/uff.png', 'Operador de Prueba'),
(10, 'FDR4T5TTRFST5', 'Operador Prueba-2', 'http://5.78.73.87/Refills/Operators/linkedin.png', 'Prueba-2');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint NOT NULL,
  `document_type` enum('NIT','CC','CE','TI') COLLATE utf8mb3_spanish_ci NOT NULL,
  `document_number` varchar(30) COLLATE utf8mb3_spanish_ci NOT NULL,
  `names` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL,
  `lastnames` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb3_spanish_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `user_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Tabla de los Perfiles de los Usuarios del Sistema';

--
-- Volcado de datos para la tabla `profiles`
--

INSERT INTO `profiles` (`id`, `document_type`, `document_number`, `names`, `lastnames`, `phone`, `address`, `image`, `user_id`) VALUES
(1, 'CC', '56456456', 'Luis', 'Novoa', '3245678765', 'Cr 123', 'http://5.78.73.87/Refills/Users/admin.jpg', 1),
(2, 'CC', '564565645', 'Pepito', 'Perez', '131434134', 'Cr 22', NULL, 2),
(3, 'CC', '43534534453', 'Valentina', 'Lozano', '3112478596', 'Cr 545', 'http://5.78.73.87/Refills/Users/valentina.jpg', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `refills`
--

CREATE TABLE `refills` (
  `id` bigint NOT NULL,
  `date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `price` decimal(13,2) NOT NULL,
  `phone_number` varchar(30) COLLATE utf8mb3_spanish_ci NOT NULL,
  `description` text COLLATE utf8mb3_spanish_ci,
  `user_id` bigint NOT NULL,
  `operator_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Tabla de las Recargas Realizadas a los Numeros por Operador';

--
-- Volcado de datos para la tabla `refills`
--

INSERT INTO `refills` (`id`, `date_time`, `price`, `phone_number`, `description`, `user_id`, `operator_id`) VALUES
(2, '2025-09-22 12:30:36', 15000.00, '3165143289', 'Recarga', 2, 4),
(4, '2025-09-22 12:33:22', 30000.00, '3175656438', NULL, 2, 9),
(5, '2025-09-22 13:07:57', 30000.00, '3175656438', NULL, 2, 9),
(6, '2025-09-22 13:55:10', 30000.00, '3175656438', NULL, 2, 9),
(7, '2025-09-22 15:18:45', 30000.00, '3175656438', NULL, 2, 9),
(8, '2025-09-22 16:06:43', 100000.00, '3166403530', 'Recarga de Prueba!', 2, 2),
(9, '2025-09-22 16:06:50', 80000.00, '3156325847', '', 2, 1),
(10, '2025-09-22 16:08:37', 55000.00, '3205876935', '', 2, 3),
(11, '2025-09-22 16:45:59', 50000.00, '3225698731', '', 2, 2),
(12, '2025-09-22 20:35:45', 25000.00, '3158694252', 'Primer Recarga Valen!!!', 3, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint NOT NULL,
  `email` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL,
  `status` int NOT NULL,
  `roles` varchar(255) COLLATE utf8mb3_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Tabla de los Usuarios del Sistema';

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `status`, `roles`) VALUES
(1, 'admin.123@hotmail.com', '$2a$10$osEdE6bVfoFl0ATB6b.pW.AHH26IST.F4DGfk1SgfP71foIUeowxC', 1, 'ADMIN'),
(2, 'pruebas@gmail.com', '$2a$10$QwcYbIxlR5v2xJm9v5xIvuEQskT4FzNIIPx//rP.LB.NvtEJS5i/e', 1, 'SELLER'),
(3, 'valentina123@gmail.com', '$2a$10$ljQ4X7/znmOsKAebI2H6zO/z3ZJeQhG6yDshUwTRhO8LszvvxD3me', 1, 'SELLER');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `operators`
--
ALTER TABLE `operators`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indices de la tabla `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `refills`
--
ALTER TABLE `refills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `operator_id` (`operator_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `operators`
--
ALTER TABLE `operators`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `refills`
--
ALTER TABLE `refills`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `refills`
--
ALTER TABLE `refills`
  ADD CONSTRAINT `refills_ibfk_1` FOREIGN KEY (`operator_id`) REFERENCES `operators` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `refills_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
