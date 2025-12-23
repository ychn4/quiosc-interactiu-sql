-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: db
-- Tiempo de generación: 11-12-2025 a las 14:28:24
-- Versión del servidor: 10.11.13-MariaDB-ubu2204
-- Versión de PHP: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `PROJECTE_SQL_GRUP_1`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`%` PROCEDURE `AFEGIR_COMANDA` (IN `p_nom_usuari` VARCHAR(100), IN `p_acompanyament` VARCHAR(100), IN `p_hamburguesa` VARCHAR(100), IN `p_beguda` VARCHAR(100), IN `p_postres` VARCHAR(100))   BEGIN
    INSERT INTO COMANDES (nom_usuari, acompanyament, hamburguesa, beguda, postres)
    VALUES (
        p_nom_usuari,
        (SELECT id FROM PRODUCTES WHERE `nom_producte` = p_acompanyament LIMIT 1),
        (SELECT id FROM PRODUCTES WHERE `nom_producte` = p_hamburguesa LIMIT 1),
        (SELECT id FROM PRODUCTES WHERE `nom_producte` = p_beguda LIMIT 1),
        (SELECT id FROM PRODUCTES WHERE `nom_producte` = p_postres LIMIT 1)
    );
END$$

CREATE DEFINER=`root`@`%` PROCEDURE `encarrecs_usuari` (IN `p_nom` VARCHAR(100))   BEGIN
	SELECT * 
	FROM COMANDES
	WHERE nom_usuari = p_nom;
END$$

--
-- Funciones
--
CREATE DEFINER=`root`@`%` FUNCTION `CONSULTA_CAT_PROD` (`nomProd` VARCHAR(100)) RETURNS VARCHAR(100) CHARSET utf8mb4 COLLATE utf8mb4_general_ci DETERMINISTIC READS SQL DATA BEGIN
    
    DECLARE cat VARCHAR(100);
    
    SELECT categoria INTO cat
    FROM PRODUCTES
    WHERE `nom_producte` = nomProd
    LIMIT 1;

    RETURN cat;
END$$

CREATE DEFINER=`root`@`%` FUNCTION `valoracio_producte` (`codi` INT) RETURNS DOUBLE DETERMINISTIC BEGIN
	RETURN(
		SELECT AVG(valoracio)
    	FROM COMANDES
		WHERE codi_producte = codi
);
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `COMANDES`
--

CREATE TABLE `COMANDES` (
  `id_comanda` int(11) NOT NULL,
  `id_usuari` int(11) NOT NULL,
  `id_treballador` int(11) NOT NULL,
  `data_recepcio` datetime DEFAULT current_timestamp(),
  `comentaris` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `COMANDES`
--

INSERT INTO `COMANDES` (`id_comanda`, `id_usuari`, `id_treballador`, `data_recepcio`, `comentaris`) VALUES
(1, 5, 1, '2025-12-07 18:03:40', 'Molt bon servei, molt ràpids i atents'),
(2, 6, 2, '2025-12-07 18:09:36', 'El mejar bo, però massa soroll al local'),
(3, 1, 3, '2025-12-10 19:16:03', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `COMPRA`
--

CREATE TABLE `COMPRA` (
  `id_compra` int(11) NOT NULL,
  `id_proveidor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `COMPRA`
--

INSERT INTO `COMPRA` (`id_compra`, `id_proveidor`) VALUES
(3, 1),
(2, 2),
(1, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `COMPRA_PROVEIDOR`
--

CREATE TABLE `COMPRA_PROVEIDOR` (
  `id_compra` int(11) NOT NULL,
  `id_producte` int(11) NOT NULL,
  `quantitat` int(11) NOT NULL,
  `cost_unitari` decimal(10,2) DEFAULT NULL,
  `cost_total` decimal(10,2) GENERATED ALWAYS AS (`quantitat` * `cost_unitari`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `COMPRA_PROVEIDOR`
--

INSERT INTO `COMPRA_PROVEIDOR` (`id_compra`, `id_producte`, `quantitat`, `cost_unitari`) VALUES
(1, 4, 2, 5.00),
(1, 10, 20, 3.00),
(1, 16, 3, 1.00),
(1, 17, 4, 2.00),
(1, 18, 10, 2.00),
(1, 19, 5, 1.00),
(1, 20, 4, 2.00),
(1, 21, 9, 3.00),
(2, 2, 4, 6.00),
(2, 10, 10, 2.99),
(2, 11, 15, 1.00),
(2, 12, 5, 4.00),
(2, 13, 4, 4.00),
(2, 14, 5, 5.00),
(2, 15, 10, 1.00),
(3, 1, 3, 5.00),
(3, 3, 3, 5.00),
(3, 5, 7, 2.00),
(3, 6, 8, 3.00),
(3, 7, 2, 6.00),
(3, 8, 10, 1.00),
(3, 9, 10, 1.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `DETALL_COMANDA`
--

CREATE TABLE `DETALL_COMANDA` (
  `id` int(11) NOT NULL,
  `codi_usuari` int(11) DEFAULT NULL,
  `codi_producte` int(11) DEFAULT NULL,
  `comanda` int(11) DEFAULT NULL,
  `quantitat` int(11) DEFAULT NULL,
  `valoracio` int(11) DEFAULT NULL CHECK (`valoracio` between 1 and 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `DETALL_COMANDA`
--

INSERT INTO `DETALL_COMANDA` (`id`, `codi_usuari`, `codi_producte`, `comanda`, `quantitat`, `valoracio`) VALUES
(1, 5, 1, 1, 1, 4),
(2, 5, 5, 1, 1, 2),
(3, 5, 9, 1, 1, 5),
(4, 5, 16, 1, 1, 5),
(5, 6, 4, 2, 2, 1),
(6, 6, 13, 2, 1, 3),
(7, 6, 5, 2, 3, 5),
(8, 7, 15, 2, 2, NULL),
(9, 3, 2, 3, 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PRODUCTES`
--

CREATE TABLE `PRODUCTES` (
  `id` int(10) NOT NULL,
  `nom_producte` varchar(30) NOT NULL,
  `imatge` varchar(200) NOT NULL,
  `categoria` varchar(30) NOT NULL,
  `preu` decimal(30,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Taula per introduïr nous usuaris a la bbdd';

--
-- Volcado de datos para la tabla `PRODUCTES`
--

INSERT INTO `PRODUCTES` (`id`, `nom_producte`, `imatge`, `categoria`, `preu`) VALUES
(1, 'Hamburguesa Clàssica', 'https://marcos-torres-jurado.neocities.org/toditoysabroso/img/carta/hamburguesa/clasica.png', 'Hamburgueses', 6),
(2, 'Hamburguesa Doble Formatge', 'https://api-middleware-mcd.mcdonaldscupones.com/media/image/product$kqX0WMtx/200/200/original?country=co', 'Hamburgueses', 8),
(3, 'Hamburguesa BBQ', 'https://static.vecteezy.com/system/resources/previews/027/145/391/non_2x/delicious-bbq-burger-isolated-on-transparent-background-png.png', 'Hamburgueses', 7),
(4, 'Hamburguesa Vegana', 'https://png.pngtree.com/png-vector/20240607/ourmid/pngtree-vegan-meat-free-plant-based-burger-png-image_12638781.png', 'Hamburgueses', 7),
(5, 'Patates Fregides', 'https://www.hambrea.com/wp-content/uploads/2023/10/patatas-3-salsas.webp', 'Acompanyaments', 3),
(6, 'Patates Deluxe', 'https://bocateriavaldepasillas.com/wp-content/uploads/2024/02/patatas-deluxe.png', 'Acompanyaments', 3),
(7, 'Nuggets (6 uds)', 'https://burgerking.com.mt/wp-content/uploads/2020/03/KING-NUGGETS-X9.png', 'Acompanyaments', 4),
(8, 'Anells de Ceba', 'https://www.pizzeriavictoria.es/wp-content/uploads/2020/01/products-aroscebolla.png', 'Acompanyaments', 4),
(9, 'Refresc Mitjà', 'https://deor.es/10045-thickbox_default/cocacola-zero-lata-33cl-24-uds.webp', 'Begudes', 2),
(10, 'Refresc Gran', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZGbh07mWOd1SvZgt43R3jy1fN63VxQHpfUA&s', 'Begudes', 2),
(11, 'Aigua Mineral', 'https://tenda.elmasove.com/wp-content/uploads/2014/11/aigua-de-ribes-6-15-L.png', 'Begudes', 1),
(12, 'Batut de Maduixa', 'https://cdn.pixabay.com/photo/2018/04/03/19/40/milkshake-3287788_1280.png', 'Begudes', 3),
(13, 'Gelat de Vainilla', 'https://www.ben-jerrys.es/files/live/sites/systemsite/files/EU%20Specific%20Assets/Flavors/Product%20Assets/Vanilla%20Ice%20Cream/web_Tower_Vanilla_RGB_HR2_60M.png', 'Postres', 2),
(14, 'McFlurry Xocolata', 'https://mcdonalds.es/api/cms/images/Z41IJpbqstJ99nTR_Hero-McFlurry-Kitkat_desk.png?auto=format,compress&rect=524,0,873,679&w=360&h=280', 'Postres', 3),
(15, 'Pastís de Formatge', 'https://theoriginalcheesecake.com/wp-content/uploads/2022/05/trozo-tqd-web-OK.png', 'Postres', 3),
(16, 'Sundae de Caramel', 'https://www.mcdonalds.be/_webdata/product-images/sundae-ijsjes-caramel.png', 'Postres', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PRODUCTE_INGREDIENT`
--

CREATE TABLE `PRODUCTE_INGREDIENT` (
  `id_producte` int(11) NOT NULL,
  `id_ingredient` int(11) NOT NULL,
  `quantitat` decimal(10,2) DEFAULT 1.00,
  `unitats` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `PRODUCTE_INGREDIENT`
--

INSERT INTO `PRODUCTE_INGREDIENT` (`id_producte`, `id_ingredient`, `quantitat`, `unitats`) VALUES
(1, 1, 100.00, 'g'),
(1, 3, 1.00, 'rodanxa'),
(1, 8, 8.00, 'g'),
(1, 9, 10.00, 'g'),
(1, 21, 2.00, 'unitats'),
(2, 1, 100.00, 'g'),
(2, 3, 4.00, 'rodanxes'),
(2, 8, 8.00, 'g'),
(2, 9, 10.00, 'g'),
(2, 21, 2.00, 'unitats'),
(3, 1, 100.00, 'g'),
(3, 3, 1.00, 'rodanxa'),
(3, 4, 15.00, 'mL'),
(3, 8, 8.00, 'g'),
(3, 9, 10.00, 'g'),
(3, 21, 2.00, 'unitats'),
(4, 2, 110.00, 'g'),
(4, 8, 8.00, 'g'),
(4, 9, 10.00, 'g'),
(4, 21, 2.00, 'unitats'),
(5, 5, 100.00, 'g'),
(6, 6, 110.00, 'g'),
(7, 7, 6.00, 'peces'),
(8, 19, 120.00, 'g'),
(9, 10, 500.00, 'mL'),
(10, 10, 750.00, 'mL'),
(10, 18, 10.00, 'g'),
(11, 11, 1.00, 'ampolla'),
(11, 18, 5.00, 'g'),
(12, 12, 10.00, 'g'),
(12, 17, 250.00, 'mL'),
(12, 18, 5.00, 'g'),
(13, 13, 150.00, 'g'),
(14, 14, 100.00, 'mL'),
(14, 20, 10.00, 'g'),
(15, 15, 1.00, 'unitat'),
(16, 14, 100.00, 'mL'),
(16, 16, 10.00, 'mL');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PROVEIDORS`
--

CREATE TABLE `PROVEIDORS` (
  `id_proveidor` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `PROVEIDORS`
--

INSERT INTO `PROVEIDORS` (`id_proveidor`, `nom`, `email`, `telefon`) VALUES
(1, 'Grup Aliment', 'grupaliment@gmail.com', '934742250'),
(2, 'Makro ', 'makro@gmail.com ', '900907503'),
(3, 'Mercadona', 'mercadona@gmail.com', '800500220');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PROVEIDOR_SUBMINISTRES`
--

CREATE TABLE `PROVEIDOR_SUBMINISTRES` (
  `id_proveidor` int(11) NOT NULL,
  `id_producte` int(11) NOT NULL,
  `quantitat_unitat` int(11) DEFAULT NULL,
  `unitats` varchar(55) NOT NULL,
  `preu_unitat` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `PROVEIDOR_SUBMINISTRES`
--

INSERT INTO `PROVEIDOR_SUBMINISTRES` (`id_proveidor`, `id_producte`, `quantitat_unitat`, `unitats`, `preu_unitat`) VALUES
(1, 1, 1000, 'g', 5.00),
(1, 3, 50, 'rodanxes', 5.00),
(1, 5, 2000, 'g', 2.00),
(1, 6, 2000, 'g', 3.00),
(1, 7, 100, 'peces', 6.00),
(1, 8, 1000, 'g', 1.00),
(1, 9, 1000, 'g', 1.00),
(2, 2, 1000, 'g', 6.00),
(2, 10, 2000, 'mL', 2.99),
(2, 11, 1, 'ampolla de 50cL', 1.00),
(2, 12, 1000, 'g', 4.00),
(2, 13, 3500, 'g', 4.00),
(2, 14, 4500, 'g', 5.00),
(2, 15, 1, 'unitat', 1.00),
(3, 4, 1, 'pot de 500mL', 2.00),
(3, 10, 2000, 'mL', 3.00),
(3, 16, 500, 'mL', 1.00),
(3, 17, 2500, 'mL', 2.00),
(3, 18, 1000, 'g', 2.00),
(3, 19, 1000, 'g', 1.00),
(3, 20, 500, 'g', 2.00),
(3, 21, 6, 'unitats', 3.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `SUBMINISTRES`
--

CREATE TABLE `SUBMINISTRES` (
  `id_producte` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `SUBMINISTRES`
--

INSERT INTO `SUBMINISTRES` (`id_producte`, `nom`) VALUES
(1, 'Carn hamburguesa de vadella'),
(2, 'Carn vegana'),
(3, 'Cheddar'),
(4, 'Pot salsa BBQ '),
(5, 'Patates per fregir'),
(6, 'Patates Deluxe per fregir'),
(7, 'Nuggets congelats'),
(8, 'Tomaquet'),
(9, 'Enciam '),
(10, 'Refrescs'),
(11, 'Aigua 0.5 cL'),
(12, 'Maduixes '),
(13, 'Gelat de vainilla'),
(14, 'Gelat de nata '),
(15, 'Pastis de formatge congelat'),
(16, 'Caramel liquid'),
(17, 'Llet'),
(18, 'Gel'),
(19, 'Ceba '),
(20, 'Xocolata'),
(21, 'Pa hamburguesa ');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `TREBALLADORS`
--

CREATE TABLE `TREBALLADORS` (
  `id_treballador` int(11) NOT NULL,
  `nom` varchar(55) NOT NULL,
  `telefon` int(11) NOT NULL,
  `dni/nie` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `TREBALLADORS`
--

INSERT INTO `TREBALLADORS` (`id_treballador`, `nom`, `telefon`, `dni/nie`) VALUES
(1, 'Maria', 123456789, '12345678-Z'),
(2, 'Roberto', 535362710, '84291563-M'),
(3, 'Juanka ', 453627189, '50739241-L'),
(4, 'Lola', 109846283, '29658174-Q');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `USUARIS`
--

CREATE TABLE `USUARIS` (
  `id` int(11) NOT NULL,
  `nom` varchar(30) NOT NULL,
  `correu` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `USUARIS`
--

INSERT INTO `USUARIS` (`id`, `nom`, `correu`) VALUES
(1, 'Joan', 'joan@gmail.com'),
(2, 'Guim', 'guim@gmail.com'),
(3, 'Yi', 'yi@gmail.com'),
(4, 'Jiajun', 'jiajun@gmail.com'),
(5, 'Anna', 'anna@gmail.com'),
(6, 'Xavi', 'xavi@gmail.com'),
(7, 'Marcos', 'marcos@gmail.com');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `COMANDES`
--
ALTER TABLE `COMANDES`
  ADD PRIMARY KEY (`id_comanda`),
  ADD KEY `id_treballador` (`id_treballador`),
  ADD KEY `id_usuari` (`id_usuari`);

--
-- Indices de la tabla `COMPRA`
--
ALTER TABLE `COMPRA`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `id_proveidor` (`id_proveidor`);

--
-- Indices de la tabla `COMPRA_PROVEIDOR`
--
ALTER TABLE `COMPRA_PROVEIDOR`
  ADD PRIMARY KEY (`id_compra`,`id_producte`),
  ADD KEY `id_producte` (`id_producte`);

--
-- Indices de la tabla `DETALL_COMANDA`
--
ALTER TABLE `DETALL_COMANDA`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comanda` (`comanda`),
  ADD KEY `codi_usuari` (`codi_usuari`),
  ADD KEY `codi_producte` (`codi_producte`);

--
-- Indices de la tabla `PRODUCTES`
--
ALTER TABLE `PRODUCTES`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `PRODUCTE_INGREDIENT`
--
ALTER TABLE `PRODUCTE_INGREDIENT`
  ADD PRIMARY KEY (`id_producte`,`id_ingredient`),
  ADD KEY `id_ingredient` (`id_ingredient`);

--
-- Indices de la tabla `PROVEIDORS`
--
ALTER TABLE `PROVEIDORS`
  ADD PRIMARY KEY (`id_proveidor`);

--
-- Indices de la tabla `PROVEIDOR_SUBMINISTRES`
--
ALTER TABLE `PROVEIDOR_SUBMINISTRES`
  ADD PRIMARY KEY (`id_proveidor`,`id_producte`),
  ADD KEY `id_producte` (`id_producte`);

--
-- Indices de la tabla `SUBMINISTRES`
--
ALTER TABLE `SUBMINISTRES`
  ADD PRIMARY KEY (`id_producte`);

--
-- Indices de la tabla `TREBALLADORS`
--
ALTER TABLE `TREBALLADORS`
  ADD PRIMARY KEY (`id_treballador`);

--
-- Indices de la tabla `USUARIS`
--
ALTER TABLE `USUARIS`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `COMANDES`
--
ALTER TABLE `COMANDES`
  MODIFY `id_comanda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `COMPRA`
--
ALTER TABLE `COMPRA`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `DETALL_COMANDA`
--
ALTER TABLE `DETALL_COMANDA`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `PRODUCTES`
--
ALTER TABLE `PRODUCTES`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `SUBMINISTRES`
--
ALTER TABLE `SUBMINISTRES`
  MODIFY `id_producte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `USUARIS`
--
ALTER TABLE `USUARIS`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `COMANDES`
--
ALTER TABLE `COMANDES`
  ADD CONSTRAINT `COMANDES_ibfk_1` FOREIGN KEY (`id_treballador`) REFERENCES `TREBALLADORS` (`id_treballador`),
  ADD CONSTRAINT `COMANDES_ibfk_2` FOREIGN KEY (`id_usuari`) REFERENCES `USUARIS` (`id`);

--
-- Filtros para la tabla `COMPRA`
--
ALTER TABLE `COMPRA`
  ADD CONSTRAINT `COMPRA_ibfk_1` FOREIGN KEY (`id_proveidor`) REFERENCES `PROVEIDORS` (`id_proveidor`);

--
-- Filtros para la tabla `COMPRA_PROVEIDOR`
--
ALTER TABLE `COMPRA_PROVEIDOR`
  ADD CONSTRAINT `COMPRA_PROVEIDOR_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `COMPRA` (`id_compra`) ON DELETE CASCADE,
  ADD CONSTRAINT `COMPRA_PROVEIDOR_ibfk_2` FOREIGN KEY (`id_producte`) REFERENCES `SUBMINISTRES` (`id_producte`);

--
-- Filtros para la tabla `DETALL_COMANDA`
--
ALTER TABLE `DETALL_COMANDA`
  ADD CONSTRAINT `DETALL_COMANDA_ibfk_1` FOREIGN KEY (`codi_usuari`) REFERENCES `USUARIS` (`id`),
  ADD CONSTRAINT `DETALL_COMANDA_ibfk_2` FOREIGN KEY (`codi_producte`) REFERENCES `PRODUCTES` (`id`),
  ADD CONSTRAINT `DETALL_COMANDA_ibfk_3` FOREIGN KEY (`comanda`) REFERENCES `COMANDES` (`id_comanda`);

--
-- Filtros para la tabla `PRODUCTE_INGREDIENT`
--
ALTER TABLE `PRODUCTE_INGREDIENT`
  ADD CONSTRAINT `PRODUCTE_INGREDIENT_ibfk_1` FOREIGN KEY (`id_producte`) REFERENCES `PRODUCTES` (`id`),
  ADD CONSTRAINT `PRODUCTE_INGREDIENT_ibfk_2` FOREIGN KEY (`id_ingredient`) REFERENCES `SUBMINISTRES` (`id_producte`);

--
-- Filtros para la tabla `PROVEIDOR_SUBMINISTRES`
--
ALTER TABLE `PROVEIDOR_SUBMINISTRES`
  ADD CONSTRAINT `PROVEIDOR_SUBMINISTRES_ibfk_1` FOREIGN KEY (`id_proveidor`) REFERENCES `PROVEIDORS` (`id_proveidor`),
  ADD CONSTRAINT `PROVEIDOR_SUBMINISTRES_ibfk_2` FOREIGN KEY (`id_producte`) REFERENCES `SUBMINISTRES` (`id_producte`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
