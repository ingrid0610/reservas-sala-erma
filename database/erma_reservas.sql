-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 20:03:53
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Crear y seleccionar la base de datos para la instalación de prueba
CREATE DATABASE IF NOT EXISTS `erma_reservas` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `erma_reservas`;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `erma_reservas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente`
--

CREATE TABLE `docente` (
  `id_usuario` int(11) NOT NULL,
  `asignatura` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `docente`
--

-- Docentes ficticios para demostración
INSERT INTO `docente` (`id_usuario`, `asignatura`) VALUES
(1, 'Lengua y Literatura'),
(6, 'Programación'),
(7, 'Ciencias Naturales'),
(8, 'Matemática');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `espacio`
--

CREATE TABLE `espacio` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `ubicacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `espacio`
--

-- Espacios ficticios de una institución educativa
INSERT INTO `espacio` (`id`, `nombre`, `ubicacion`) VALUES
(1, 'Aula de Informática', 'Edificio principal - Planta baja'),
(2, 'Laboratorio de Ciencias', 'Edificio principal - Primer piso'),
(3, 'Sala Multimedia', 'Edificio anexo - Planta baja'),
(4, 'Sala de Reuniones', 'Edificio principal - Segundo piso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `id_usuario` int(11) NOT NULL,
  `grupo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Datos ficticios para la tabla `estudiante`
--

INSERT INTO `estudiante` (`id_usuario`, `grupo`) VALUES
(2, '3.º Bachillerato - Informática');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `material`
--

CREATE TABLE `material` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `material`
--

INSERT INTO `material` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Televisión', 'Pantalla para presentaciones'),
(2, 'Proyector', 'Proyector para presentaciones'),
(3, 'Computadora', 'PC para presentaciones');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reserva`
--

CREATE TABLE `reserva` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `espacio_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `fechaInicio` time NOT NULL,
  `fechaFin` time NOT NULL,
  `recurrente` tinyint(1) DEFAULT 0,
  `estado` varchar(20) DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reserva`
--

-- Reservas de demostración. Las fechas se calculan al importar el archivo
-- para que las reservas pendientes siempre queden en días futuros.
INSERT INTO `reserva` (`id`, `usuario_id`, `espacio_id`, `fecha`, `fechaInicio`, `fechaFin`, `recurrente`, `estado`) VALUES
(59, 7, 1, DATE_SUB(CURDATE(), INTERVAL 30 DAY), '10:00:00', '12:30:00', 0, 'cancelada'),
(60, 1, 2, DATE_SUB(CURDATE(), INTERVAL 20 DAY), '08:00:00', '09:00:00', 0, 'cancelada'),
(61, 6, 3, DATE_SUB(CURDATE(), INTERVAL 10 DAY), '14:00:00', '15:00:00', 0, 'cancelada'),
(62, 8, 4, DATE_SUB(CURDATE(), INTERVAL 5 DAY), '19:00:00', '20:00:00', 0, 'cancelada'),
(63, 7, 1, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '08:00:00', '09:10:00', 0, 'pendiente'),
(64, 1, 2, DATE_ADD(CURDATE(), INTERVAL 4 DAY), '14:00:00', '16:25:00', 0, 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reserva_material`
--

CREATE TABLE `reserva_material` (
  `reserva_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL CHECK (`cantidad` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reserva_material`
--

INSERT INTO `reserva_material` (`reserva_id`, `material_id`, `cantidad`) VALUES
(59, 1, 1),
(60, 1, 1),
(61, 1, 1),
(62, 1, 1),
(63, 3, 1),
(64, 3, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` enum('Docente','Estudiante') NOT NULL,
  `area` varchar(100) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `materiales` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

-- Usuarios ficticios para pruebas; no corresponden a personas reales
INSERT INTO `usuario` (`id`, `nombre`, `tipo`, `area`, `creado_en`, `materiales`) VALUES
(1, 'Valentina Rodríguez', 'Docente', 'Lengua y Literatura', '2026-10-29 09:30:08', NULL),
(2, 'Martín Fernández', 'Estudiante', 'Informática', '2026-10-30 10:15:11', NULL),
(6, 'Juan Pérez', 'Docente', 'Programación', '2026-11-05 08:33:09', NULL),
(7, 'Carlos Méndez', 'Docente', 'Ciencias Naturales', '2026-11-05 09:11:32', NULL),
(8, 'Ana Silva', 'Docente', 'Matemática', '2026-11-05 10:33:46', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`id_usuario`);

--
-- Indices de la tabla `espacio`
--
ALTER TABLE `espacio`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`id_usuario`);

--
-- Indices de la tabla `material`
--
ALTER TABLE `material`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `espacio_id` (`espacio_id`);

--
-- Indices de la tabla `reserva_material`
--
ALTER TABLE `reserva_material`
  ADD PRIMARY KEY (`reserva_id`,`material_id`),
  ADD KEY `material_id` (`material_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `espacio`
--
ALTER TABLE `espacio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `material`
--
ALTER TABLE `material`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `reserva`
--
ALTER TABLE `reserva`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `docente`
--
ALTER TABLE `docente`
  ADD CONSTRAINT `docente_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD CONSTRAINT `estudiante_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`espacio_id`) REFERENCES `espacio` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reserva_material`
--
ALTER TABLE `reserva_material`
  ADD CONSTRAINT `reserva_material_ibfk_1` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reserva_material_ibfk_2` FOREIGN KEY (`material_id`) REFERENCES `material` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
