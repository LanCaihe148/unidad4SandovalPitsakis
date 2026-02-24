hpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 24-02-2026 a las 16:28:39
-- Versión del servidor: 8.0.44
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `biblioteca_uni4`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add autor', 7, 'add_autor'),
(26, 'Can change autor', 7, 'change_autor'),
(27, 'Can delete autor', 7, 'delete_autor'),
(28, 'Can view autor', 7, 'view_autor'),
(29, 'Can add categoria', 8, 'add_categoria'),
(30, 'Can change categoria', 8, 'change_categoria'),
(31, 'Can delete categoria', 8, 'delete_categoria'),
(32, 'Can view categoria', 8, 'view_categoria'),
(33, 'Can add libro', 9, 'add_libro'),
(34, 'Can change libro', 9, 'change_libro'),
(35, 'Can delete libro', 9, 'delete_libro'),
(36, 'Can view libro', 9, 'view_libro'),
(37, 'Can add prestamo', 10, 'add_prestamo'),
(38, 'Can change prestamo', 10, 'change_prestamo'),
(39, 'Can delete prestamo', 10, 'delete_prestamo'),
(40, 'Can view prestamo', 10, 'view_prestamo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$XJtJlPYq6ByS6j52vyRvBn$aD4lsaf4eRHPSyU+vRJe8a/zghfRmsnqZNEAeA8iu4M=', '2026-02-24 15:29:46.557744', 1, 'admin', '', '', 'admin@biblioteca.com', 1, 1, '2026-02-23 16:32:55.496235');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`)
) ;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-02-23 16:55:47.497002', '1', 'Richard Ellman', 1, '[{\"added\": {}}]', 7, 1),
(2, '2026-02-23 16:58:54.694239', '2', 'Benjamin Moser', 1, '[{\"added\": {}}]', 7, 1),
(3, '2026-02-23 17:00:03.285186', '3', 'Stefan Zweig', 1, '[{\"added\": {}}]', 7, 1),
(4, '2026-02-23 17:08:12.596193', '1', 'Ciencia', 1, '[{\"added\": {}}]', 8, 1),
(5, '2026-02-23 17:08:30.733081', '2', 'Ficción', 1, '[{\"added\": {}}]', 8, 1),
(6, '2026-02-23 17:09:19.112052', '3', 'Historia', 1, '[{\"added\": {}}]', 8, 1),
(7, '2026-02-23 17:10:09.932375', '1', 'El principito - Richard Ellman', 1, '[{\"added\": {}}]', 9, 1),
(8, '2026-02-23 17:11:22.581441', '2', 'Don Quijote de la Mancha - Stefan Zweig', 1, '[{\"added\": {}}]', 9, 1),
(9, '2026-02-23 17:13:54.731465', '3', '1984 - Richard Ellman', 1, '[{\"added\": {}}]', 9, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'libros', 'autor'),
(8, 'libros', 'categoria'),
(9, 'libros', 'libro'),
(10, 'libros', 'prestamo'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-02-23 16:32:15.671872'),
(2, 'auth', '0001_initial', '2026-02-23 16:32:16.508954'),
(3, 'admin', '0001_initial', '2026-02-23 16:32:16.722466'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-02-23 16:32:16.736646'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-02-23 16:32:16.749682'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-02-23 16:32:16.917737'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-02-23 16:32:17.006973'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-02-23 16:32:17.046936'),
(9, 'auth', '0004_alter_user_username_opts', '2026-02-23 16:32:17.057852'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-02-23 16:32:17.143303'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-02-23 16:32:17.148184'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-02-23 16:32:17.159184'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-02-23 16:32:17.253668'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-02-23 16:32:17.362062'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-02-23 16:32:17.398882'),
(16, 'auth', '0011_update_proxy_permissions', '2026-02-23 16:32:17.414696'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-02-23 16:32:17.503759'),
(18, 'libros', '0001_initial', '2026-02-23 16:32:18.241649'),
(19, 'sessions', '0001_initial', '2026-02-23 16:32:18.289158');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('gov5jp74bv8xs1a2hjlkeh5chyorhp9s', '.eJxVjMsOwiAQAP-FsyFsy6sevfsNZBe2UjWQlPZk_Hcl6UGvM5N5iYD7lsPeeA1LEmcB4vTLCOODSxfpjuVWZaxlWxeSPZGHbfJaEz8vR_s3yNhy3xIPAJoQ06y94dFjdGoySZFyMLPHL5qsRUOgrfcUleUEwzDZUUVw4v0B6u83lQ:1vud9O:mKpV3iwh6vpkfNT0tOJt1taWT_VgA49b2DaL_-LZOwI', '2026-03-09 21:07:30.141921'),
('qml5cunsezzz3umqumbzw6ojz8q10qqa', '.eJxVjMsOwiAQAP-FsyFsy6sevfsNZBe2UjWQlPZk_Hcl6UGvM5N5iYD7lsPeeA1LEmcB4vTLCOODSxfpjuVWZaxlWxeSPZGHbfJaEz8vR_s3yNhy3xIPAJoQ06y94dFjdGoySZFyMLPHL5qsRUOgrfcUleUEwzDZUUVw4v0B6u83lQ:1vuZAm:p99E3E9e5CHMs8jxs9rf-Z4UMC41UtETnolX_HomBw4', '2026-03-09 16:52:40.073190');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros_autor`
--

DROP TABLE IF EXISTS `libros_autor`;
CREATE TABLE IF NOT EXISTS `libros_autor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `pais_origen` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biografia` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `libros_autor_nombre_apellido_94aa8765_uniq` (`nombre`,`apellido`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `libros_autor`
--

INSERT INTO `libros_autor` (`id`, `nombre`, `apellido`, `fecha_nacimiento`, `pais_origen`, `biografia`, `foto`, `fecha_creacion`) VALUES
(1, 'Richard', 'Ellman', '2026-02-23', 'Estados Unidos', 'Nadie lo conoce', 'https://upload.wikimedia.org/wikipedia/en/d/dd/Richard_Ellmann.jpghttps://upload.wikimedia.org/wikipedia/en/d/dd/Richard_Ellmann.jpg', '2026-02-23 16:55:47.495002'),
(2, 'Benjamin', 'Moser', '2026-02-20', 'Estados Unidos', 'Cuatro ojos parece harry potter', 'https://the-talks.com/wp-content/uploads/2020/08/Benjamin-Moser-01-1460x760.jpg', '2026-02-23 16:58:54.692142'),
(3, 'Stefan', 'Zweig', '1564-04-23', 'Austria', 'Escribe mucho el', 'https://upload.wikimedia.org/wikipedia/commons/7/75/Stefan_Zweig_1900_cropped.jpg', '2026-02-23 17:00:03.284179');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros_categoria`
--

DROP TABLE IF EXISTS `libros_categoria`;
CREATE TABLE IF NOT EXISTS `libros_categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `libros_categoria`
--

INSERT INTO `libros_categoria` (`id`, `nombre`, `descripcion`, `activo`, `fecha_creacion`) VALUES
(1, 'Ciencia', 'Donde hay mucha ciencia', 1, '2026-02-23 17:08:12.594179'),
(2, 'Ficción', 'Donde hay mucha ficción', 1, '2026-02-23 17:08:30.731577'),
(3, 'Historia', 'Donde hay mucha historia', 1, '2026-02-23 17:09:19.109927');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros_libro`
--

DROP TABLE IF EXISTS `libros_libro`;
CREATE TABLE IF NOT EXISTS `libros_libro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitulo` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isbn` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `editorial` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_publicacion` date DEFAULT NULL,
  `paginas` int UNSIGNED DEFAULT NULL,
  `idioma` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagen_portada` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int UNSIGNED NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `valoracion` decimal(3,2) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `autor_id` bigint NOT NULL,
  `categoria_id` bigint DEFAULT NULL,
  `creado_por_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `libros_libr_isbn_88473c_idx` (`isbn`),
  KEY `libros_libr_titulo_8b1204_idx` (`titulo`),
  KEY `libros_libr_autor_i_ef6aa2_idx` (`autor_id`),
  KEY `libros_libro_categoria_id_2d9d7810_fk_libros_categoria_id` (`categoria_id`),
  KEY `libros_libro_creado_por_id_87a8109b_fk_auth_user_id` (`creado_por_id`)
) ;

--
-- Volcado de datos para la tabla `libros_libro`
--

INSERT INTO `libros_libro` (`id`, `titulo`, `subtitulo`, `isbn`, `editorial`, `fecha_publicacion`, `paginas`, `idioma`, `descripcion`, `imagen_portada`, `stock`, `estado`, `precio`, `valoracion`, `activo`, `fecha_creacion`, `fecha_actualizacion`, `autor_id`, `categoria_id`, `creado_por_id`) VALUES
(1, 'El principito', '', '978-84-376-01', '', NULL, NULL, 'Español', 'Un principito', '', 1, 'disponible', 100.00, 3.00, 1, '2026-02-23 17:10:09.929365', '2026-02-23 17:10:09.929365', 1, 2, 1),
(2, 'Don Quijote de la Mancha', '', '978-84-376-0', '', '1905-03-20', 2000, 'Español', 'Don quijote y sus amigos', '', 1, 'disponible', 500.00, 4.00, 1, '2026-02-23 17:11:22.578426', '2026-02-23 17:11:22.578426', 3, 3, 1),
(3, '1984', '', '978-84-376-05', '', '1997-10-30', NULL, 'Español', 'Pasó en 1984', '', 1, 'disponible', 600.00, 2.00, 1, '2026-02-23 17:13:54.729458', '2026-02-23 17:13:54.729458', 1, 1, 1),
(4, 'El Principito', '', '9781234567897', 'Editorial Planeta', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 17:39:34.365442', '2026-02-23 17:39:34.365442', 1, 1, NULL),
(5, 'El pilin', '', '9781217567897', 'Editorial Planet', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 18:32:53.648783', '2026-02-23 18:32:53.648783', 1, 1, NULL),
(6, 'El pilin', '', '9781217569999', 'Editorial Planet', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 18:41:22.127161', '2026-02-23 18:41:22.127161', 1, 1, NULL),
(7, 'El pillin', '', '9781217569992', 'Editorial Planet', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 18:51:17.983762', '2026-02-23 18:51:17.983762', 1, 1, NULL),
(8, 'El prado', '', '9781217569973', 'Editorial Planet', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 18:54:23.679761', '2026-02-23 18:54:23.680763', 1, 1, NULL),
(9, 'El prado', '', '9781217569913', 'Editorial Planet', '1943-04-06', 96, 'Español', 'Una historia filosófica sobre la amistad, el amor y la pérdida.', '', 15, 'disponible', 250.00, 4.80, 1, '2026-02-23 21:13:48.201520', '2026-02-23 21:13:48.201520', 1, 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros_prestamo`
--

DROP TABLE IF EXISTS `libros_prestamo`;
CREATE TABLE IF NOT EXISTS `libros_prestamo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha_prestamo` datetime(6) NOT NULL,
  `fecha_devolucion_esperada` date NOT NULL,
  `fecha_devolucion_real` datetime(6) DEFAULT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notas` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `libro_id` bigint NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `libros_prestamo_libro_id_16aaab94_fk_libros_libro_id` (`libro_id`),
  KEY `libros_prestamo_usuario_id_34e8aa15_fk_auth_user_id` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `libros_libro`
--
ALTER TABLE `libros_libro`
  ADD CONSTRAINT `libros_libro_autor_id_e687beda_fk_libros_autor_id` FOREIGN KEY (`autor_id`) REFERENCES `libros_autor` (`id`),
  ADD CONSTRAINT `libros_libro_categoria_id_2d9d7810_fk_libros_categoria_id` FOREIGN KEY (`categoria_id`) REFERENCES `libros_categoria` (`id`),
  ADD CONSTRAINT `libros_libro_creado_por_id_87a8109b_fk_auth_user_id` FOREIGN KEY (`creado_por_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `libros_prestamo`
--
ALTER TABLE `libros_prestamo`
  ADD CONSTRAINT `libros_prestamo_libro_id_16aaab94_fk_libros_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `libros_libro` (`id`),
  ADD CONSTRAINT `libros_prestamo_usuario_id_34e8aa15_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
